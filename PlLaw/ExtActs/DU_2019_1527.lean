import PlLaw.Ext

/-! DU/2019/1527: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1527
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2017/2290" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/2533" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1124" => .uchylony
  | "DU/2019/1155" => .uchylony
  | "DU/2019/1210" => .obowiazujacy
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/412" => .obowiazujacy
  | "DU/2019/660" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1123"⟩, ⟨0, "DU/2019/1210"⟩, ⟨0, "DU/2006/1199"⟩, ⟨101, "DU/2019/1403"⟩, ⟨101, "DU/2019/1495"⟩, ⟨101, "DU/2019/1501"⟩, ⟨101, "DU/2001/627"⟩, ⟨102, "DU/2006/1200"⟩, ⟨116, "DU/2015/1361"⟩, ⟨117, "DU/2017/2290"⟩, ⟨118, "DU/2019/1495"⟩, ⟨118, "DU/2018/317"⟩, ⟨128, "DU/2018/1356"⟩, ⟨128, "DU/2018/2533"⟩, ⟨128, "DU/2019/412"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1155"⟩, ⟨101, "DU/2019/1396"⟩, ⟨102, "DU/2019/660"⟩, ⟨118, "DU/2019/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1527
