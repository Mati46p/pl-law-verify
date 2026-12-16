import PlLaw.Ext

/-! DU/2011/322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2009/1222" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2289" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1697" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2151" => .obowiazujacy
  | "DU/2021/2354" => .uchylony
  | "DU/2021/276" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1383" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/2151"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/322"⟩, ⟨1, "DU/2021/2151"⟩, ⟨93, "DU/1964/93"⟩, ⟨100, "DU/1964/93"⟩, ⟨102, "DU/2021/1491"⟩, ⟨102, "DU/2021/2052"⟩, ⟨102, "DU/2022/1301"⟩, ⟨102, "DU/1960/168"⟩, ⟨118, "DU/1996/55"⟩, ⟨154, "DU/1993/211"⟩, ⟨188, "DU/2006/1043"⟩, ⟨189, "DU/2022/91"⟩, ⟨189, "DU/2022/583"⟩, ⟨189, "DU/2022/830"⟩, ⟨189, "DU/2022/835"⟩, ⟨189, "DU/2022/1383"⟩, ⟨189, "DU/2013/1650"⟩, ⟨190, "DU/2013/1650"⟩, ⟨191, "DU/2013/1650"⟩, ⟨192, "DU/2013/1650"⟩, ⟨195, "DU/2013/1650"⟩, ⟨312, "DU/2001/1148"⟩, ⟨332, "DU/2010/1228"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2289"⟩, ⟨93, "DU/2022/1360"⟩, ⟨102, "DU/2021/735"⟩, ⟨118, "DU/2021/276"⟩, ⟨154, "DU/2022/1233"⟩, ⟨188, "DU/2021/1697"⟩, ⟨189, "DU/2021/2354"⟩, ⟨312, "DU/2022/1124"⟩, ⟨332, "DU/2009/1222"⟩, ⟨332, "DU/2010/679"⟩, ⟨332, "DU/2001/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_322
