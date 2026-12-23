import PlLaw.Ext

/-! DU/2019/1123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2026/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2011/13"⟩, ⟨10, "DU/2011/13"⟩, ⟨11, "DU/2011/13"⟩, ⟨12, "DU/2011/13"⟩, ⟨13, "DU/2011/13"⟩, ⟨15, "DU/2017/730"⟩, ⟨15, "DU/2026/912"⟩, ⟨23, "DU/2001/627"⟩, ⟨24, "DU/2006/1199"⟩, ⟨25, "DU/1994/627"⟩, ⟨26, "DU/2001/1371"⟩, ⟨26, "DU/2011/1367"⟩, ⟨26, "DU/1997/602"⟩, ⟨26, "DU/1997/724"⟩, ⟨26, "DU/2001/636"⟩, ⟨26, "DU/2018/1480"⟩, ⟨26, "DU/2017/708"⟩, ⟨36, "DU/2009/1240"⟩, ⟨89, "DU/2024/1572"⟩, ⟨90, "DU/2006/1844"⟩, ⟨174, "DU/1997/926"⟩, ⟨179, "DU/2011/13"⟩, ⟨182, "DU/2011/1092"⟩, ⟨231, "DU/2006/1844"⟩, ⟨286, "DU/2006/61"⟩, ⟨286, "DU/1994/627"⟩, ⟨287, "DU/1994/627"⟩, ⟨289, "DU/2000/1321"⟩, ⟨289, "DU/2006/61"⟩, ⟨292, "DU/2001/627"⟩, ⟨293, "DU/2001/627"⟩, ⟨295, "DU/2001/1371"⟩, ⟨295, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨230, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1123
