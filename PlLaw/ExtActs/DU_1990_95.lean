import PlLaw.Ext

/-! DU/1990/95: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_95
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/2000/985"⟩, ⟨39, "DU/2024/1572"⟩, ⟨42, "DU/2000/985"⟩, ⟨45, "DU/2024/1572"⟩, ⟨50, "DU/2011/112"⟩, ⟨62, "DU/2011/112"⟩, ⟨76, "DU/2019/1696"⟩, ⟨85, "DU/2003/873"⟩, ⟨114, "DU/2003/873"⟩, ⟨159, "DU/2024/1907"⟩, ⟨165, "DU/2003/873"⟩, ⟨199, "DU/1997/43"⟩, ⟨202, "DU/1997/43"⟩, ⟨218, "DU/2006/1658"⟩, ⟨231, "DU/2003/717"⟩, ⟨238, "DU/1998/576"⟩, ⟨244, "DU/2006/1658"⟩, ⟨255, "DU/1998/578"⟩, ⟨256, "DU/2006/1658"⟩, ⟨257, "DU/2006/1658"⟩, ⟨313, "DU/2009/1240"⟩, ⟨325, "DU/1985/60"⟩, ⟨358, "DU/2011/112"⟩, ⟨402, "DU/2011/112"⟩, ⟨418, "DU/1995/654"⟩, ⟨420, "DU/1995/654"⟩, ⟨442, "DU/2006/708"⟩, ⟨447, "DU/1997/679"⟩, ⟨451, "DU/2001/1198"⟩, ⟨459, "DU/1974/141"⟩, ⟨474, "DU/1999/1255"⟩, ⟨477, "DU/2017/1089"⟩, ⟨516, "DU/2001/627"⟩, ⟨535, "DU/2011/112"⟩, ⟨557, "DU/1999/636"⟩, ⟨558, "DU/1997/555"⟩, ⟨572, "DU/2011/112"⟩, ⟨600, "DU/2024/1907"⟩, ⟨678, "DU/2000/718"⟩, ⟨712, "DU/1985/60"⟩, ⟨723, "DU/1985/60"⟩, ⟨735, "DU/2000/985"⟩, ⟨841, "DU/1998/578"⟩, ⟨842, "DU/1998/578"⟩, ⟨871, "DU/1960/168"⟩, ⟨883, "DU/1960/168"⟩, ⟨901, "DU/1997/679"⟩, ⟨902, "DU/2008/1458"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_95
