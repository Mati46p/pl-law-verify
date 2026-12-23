import PlLaw.Ext

/-! DU/2024/858: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_858
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2003/1176"⟩, ⟨10, "DU/2003/1176"⟩, ⟨12, "DU/2011/235"⟩, ⟨16, "DU/2003/873"⟩, ⟨22, "DU/1998/887"⟩, ⟨23, "DU/1999/636"⟩, ⟨23, "DU/2002/1673"⟩, ⟨23, "DU/1974/141"⟩, ⟨24, "DU/2004/2135"⟩, ⟨25, "DU/1991/24"⟩, ⟨26, "DU/1991/24"⟩, ⟨27, "DU/2023/1429"⟩, ⟨28, "DU/2002/1679"⟩, ⟨35, "DU/2013/1650"⟩, ⟨38, "DU/2013/1650"⟩, ⟨39, "DU/2013/1650"⟩, ⟨42, "DU/2013/1650"⟩, ⟨44, "DU/2013/1650"⟩, ⟨52, "DU/2011/887"⟩, ⟨57, "DU/1998/887"⟩, ⟨58, "DU/1998/887"⟩, ⟨60, "DU/1998/887"⟩, ⟨62, "DU/2018/646"⟩, ⟨63, "DU/1991/24"⟩, ⟨82, "DU/2003/1176"⟩, ⟨82, "DU/2010/1427"⟩, ⟨85, "DU/2011/235"⟩, ⟨93, "DU/2011/1175"⟩, ⟨104, "DU/2013/1650"⟩, ⟨107, "DU/2013/1650"⟩, ⟨108, "DU/2013/1650"⟩, ⟨111, "DU/2013/1650"⟩, ⟨113, "DU/2013/1650"⟩, ⟨171, "DU/2011/1175"⟩, ⟨184, "DU/2013/1650"⟩, ⟨213, "DU/2011/1175"⟩, ⟨225, "DU/2013/1650"⟩, ⟨244, "DU/2016/1579"⟩, ⟨265, "DU/2003/2255"⟩, ⟨268, "DU/2010/1427"⟩, ⟨279, "DU/2019/1818"⟩, ⟨279, "DU/2004/593"⟩, ⟨280, "DU/2019/1818"⟩, ⟨282, "DU/2011/1175"⟩, ⟨284, "DU/2011/1175"⟩, ⟨312, "DU/1997/776"⟩, ⟨329, "DU/2010/1427"⟩, ⟨331, "DU/1997/776"⟩, ⟨335, "DU/2011/887"⟩, ⟨357, "DU/2010/1427"⟩, ⟨361, "DU/2011/1175"⟩, ⟨364, "DU/2004/593"⟩, ⟨410, "DU/1998/887"⟩, ⟨416, "DU/1960/168"⟩, ⟨417, "DU/1960/168"⟩, ⟨418, "DU/2002/1270"⟩, ⟨419, "DU/2002/1270"⟩, ⟨478, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨502, "DU/2021/2270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_858
