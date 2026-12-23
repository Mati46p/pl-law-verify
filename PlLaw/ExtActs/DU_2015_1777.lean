import PlLaw.Ext

/-! DU/2015/1777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2023/28"⟩, ⟨23, "DU/2001/1198"⟩, ⟨37, "DU/1984/24"⟩, ⟨51, "DU/2003/717"⟩, ⟨52, "DU/2003/717"⟩, ⟨68, "DU/2019/1696"⟩, ⟨71, "DU/2019/1696"⟩, ⟨72, "DU/2019/1696"⟩, ⟨79, "DU/1989/163"⟩, ⟨82, "DU/1989/163"⟩, ⟨85, "DU/2003/717"⟩, ⟨100, "DU/2019/1696"⟩, ⟨107, "DU/2001/733"⟩, ⟨113, "DU/2003/717"⟩, ⟨114, "DU/1989/163"⟩, ⟨115, "DU/1997/741"⟩, ⟨133, "DU/1997/741"⟩, ⟨140, "DU/2017/1529"⟩, ⟨159, "DU/2003/717"⟩, ⟨162, "DU/2009/1240"⟩, ⟨176, "DU/1983/173"⟩, ⟨189, "DU/1997/741"⟩, ⟨190, "DU/2017/1529"⟩, ⟨191, "DU/1997/741"⟩, ⟨194, "DU/2001/733"⟩, ⟨197, "DU/2001/733"⟩, ⟨206, "DU/1960/168"⟩, ⟨207, "DU/2001/733"⟩, ⟨208, "DU/2003/717"⟩, ⟨210, "DU/1997/741"⟩, ⟨212, "DU/1997/741"⟩, ⟨219, "DU/1964/93"⟩, ⟨220, "DU/1994/388"⟩, ⟨225, "DU/2003/1568"⟩, ⟨227, "DU/2003/1568"⟩, ⟨229, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1777
