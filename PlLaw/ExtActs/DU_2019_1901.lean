import PlLaw.Ext

/-! DU/2019/1901: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1901
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2017/2095" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1901" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1863" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1901"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2019/1901"⟩, ⟨3, "DU/2020/284"⟩, ⟨20, "DU/2001/43"⟩, ⟨35, "DU/2020/2320"⟩, ⟨35, "DU/2020/2419"⟩, ⟨35, "DU/1997/939"⟩, ⟨40, "DU/1997/939"⟩, ⟨202, "DU/2020/1378"⟩, ⟨202, "DU/2020/1565"⟩, ⟨202, "DU/2020/2127"⟩, ⟨202, "DU/2020/2338"⟩, ⟨202, "DU/2001/627"⟩, ⟨368, "DU/2020/695"⟩, ⟨368, "DU/2020/1298"⟩, ⟨368, "DU/2020/2320"⟩, ⟨368, "DU/2021/54"⟩, ⟨368, "DU/2021/187"⟩, ⟨368, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2020/1863"⟩, ⟨35, "DU/2020/1896"⟩, ⟨202, "DU/2020/1219"⟩, ⟨368, "DU/2020/256"⟩, ⟨425, "DU/2017/2095"⟩, ⟨425, "DU/2002/1672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1901
