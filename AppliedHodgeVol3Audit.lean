import Lean

open Lean

private def allowedAxiom (a : Name) : Bool :=
  a == `propext || a == `Quot.sound

private def isUserTheorem (s : String) : Bool :=
  s.startsWith "AppliedHodgeVol3." &&
  (s.splitOn "._").length == 1 &&
  (s.splitOn ".match_").length == 1 &&
  (s.splitOn ".eq_").length == 1 &&
  !(s.endsWith ".ext") && !(s.endsWith ".ext_iff") &&
  !(s.endsWith ".inj") &&
  !(s.endsWith ".injEq") &&
  !(s.endsWith ".sizeOf_spec")

private def checkModule (modName : Name) : IO UInt32 := do
  initSearchPath (<- findSysroot)
  let env <- importModules #[{ module := modName }] {} 0
  let some modIdx := env.getModuleIdx? modName
    | IO.eprintln s!"Module {modName} not found"
      return 1
  let thms := env.constants.fold (init := #[]) fun acc name ci =>
    if env.getModuleIdxFor? name == some modIdx then
      match ci with
      | .thmInfo _ =>
        if isUserTheorem name.toString then acc.push name else acc
      | _ => acc
    else acc
  let thms := thms.qsort (fun a b => a.toString < b.toString)
  if thms.isEmpty then
    IO.eprintln "No theorems found in AppliedHodgeVol3."
    return 1
  let ctx : Core.Context :=
    { fileName := "<audit>", fileMap := default, maxHeartbeats := 0 }
  let st : Core.State := { env := env }
  let mut failures : Array String := #[]
  for name in thms do
    let (axs, _) <- Core.CoreM.toIO (Lean.collectAxioms name) ctx st
    let bad := axs.filter (fun a => !allowedAxiom a)
    if !bad.isEmpty then
      let bStr := ", ".intercalate (bad.toList.map Name.toString)
      failures := failures.push s!"{name}: disallowed axioms [{bStr}]"
  if !failures.isEmpty then
    for f in failures do IO.eprintln f
    return 1
  IO.println s!"AUDIT PASS: {thms.size} theorems in AppliedHodgeVol3 (KERNEL_ONLY, 0 sorry, 0 Classical.choice)."
  return 0

def main : IO UInt32 :=
  checkModule `AppliedHodgeVol3
