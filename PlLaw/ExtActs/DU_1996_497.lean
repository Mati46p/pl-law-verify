import PlLaw.Ext

/-! DU/1996/497: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_497
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1987/173" => .uchylony
  | "DU/1987/176" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/327" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/387" => .uchylony
  | "DU/1989/433" => .uchylony
  | "DU/1989/445" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/181" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/299" => .uchylony
  | "DU/1990/505" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/286" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1993/69" => .uchylony
  | "DU/1994/161" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/511" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1996/488" => .uchylony
  | "DU/1996/489" => .uchylony
  | "DU/1996/490" => .uchylony
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/494" => .uchylony
  | "DU/1996/495" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1996/492"⟩, ⟨3, "DU/1996/491"⟩, ⟨51, "DU/1994/385"⟩, ⟨122, "DU/1982/214"⟩, ⟨122, "DU/1984/187"⟩, ⟨122, "DU/1988/132"⟩, ⟨122, "DU/1989/178"⟩, ⟨122, "DU/1990/121"⟩, ⟨122, "DU/1991/234"⟩, ⟨122, "DU/1991/400"⟩, ⟨122, "DU/1991/425"⟩, ⟨122, "DU/1992/254"⟩, ⟨122, "DU/1992/451"⟩, ⟨122, "DU/1994/704"⟩, ⟨122, "DU/1995/640"⟩, ⟨122, "DU/1996/496"⟩, ⟨130, "DU/1991/461"⟩, ⟨130, "DU/1992/254"⟩, ⟨130, "DU/1994/214"⟩, ⟨130, "DU/1995/515"⟩, ⟨130, "DU/1996/269"⟩, ⟨130, "DU/1996/496"⟩, ⟨136, "DU/1995/702"⟩, ⟨137, "DU/1987/180"⟩, ⟨137, "DU/1989/163"⟩, ⟨137, "DU/1990/198"⟩, ⟨138, "DU/1989/163"⟩, ⟨140, "DU/1990/505"⟩, ⟨141, "DU/1995/515"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1996/490"⟩, ⟨5, "DU/1996/493"⟩, ⟨6, "DU/1996/489"⟩, ⟨7, "DU/1996/494"⟩, ⟨8, "DU/1996/495"⟩, ⟨51, "DU/1993/202"⟩, ⟨122, "DU/1989/24"⟩, ⟨122, "DU/1996/402"⟩, ⟨130, "DU/1990/180"⟩, ⟨130, "DU/1991/422"⟩, ⟨130, "DU/1995/17"⟩, ⟨130, "DU/1995/163"⟩, ⟨136, "DU/1994/511"⟩, ⟨137, "DU/1985/262"⟩, ⟨137, "DU/1989/387"⟩, ⟨137, "DU/1989/433"⟩, ⟨138, "DU/1987/173"⟩, ⟨139, "DU/1987/176"⟩, ⟨139, "DU/1989/445"⟩, ⟨140, "DU/1988/327"⟩, ⟨140, "DU/1996/404"⟩, ⟨141, "DU/1990/181"⟩, ⟨142, "DU/1990/299"⟩, ⟨143, "DU/1991/286"⟩, ⟨144, "DU/1993/69"⟩, ⟨144, "DU/1994/161"⟩, ⟨148, "DU/1996/488"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_497
