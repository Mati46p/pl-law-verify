import PlLaw.Ext

/-! DU/1990/95: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_95
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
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
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1436" => .obowiazujacy
  | "DU/2026/252" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/2000/985"⟩, ⟨39, "DU/2024/1572"⟩, ⟨42, "DU/2000/985"⟩, ⟨45, "DU/2024/1572"⟩, ⟨50, "DU/2011/112"⟩, ⟨62, "DU/2011/112"⟩, ⟨76, "DU/2019/1696"⟩, ⟨85, "DU/2003/873"⟩, ⟨108, "DU/2003/873"⟩, ⟨154, "DU/2024/1907"⟩, ⟨160, "DU/2003/873"⟩, ⟨193, "DU/1997/43"⟩, ⟨196, "DU/1997/43"⟩, ⟨211, "DU/2006/1658"⟩, ⟨224, "DU/2003/717"⟩, ⟨231, "DU/1998/576"⟩, ⟨237, "DU/2006/1658"⟩, ⟨248, "DU/1998/578"⟩, ⟨249, "DU/2006/1658"⟩, ⟨250, "DU/2006/1658"⟩, ⟨306, "DU/2009/1240"⟩, ⟨318, "DU/1985/60"⟩, ⟨351, "DU/2011/112"⟩, ⟨395, "DU/2011/112"⟩, ⟨411, "DU/1995/654"⟩, ⟨413, "DU/1995/654"⟩, ⟨435, "DU/2006/708"⟩, ⟨440, "DU/1997/679"⟩, ⟨444, "DU/2001/1198"⟩, ⟨452, "DU/1974/141"⟩, ⟨467, "DU/1999/1255"⟩, ⟨470, "DU/2017/1089"⟩, ⟨509, "DU/2001/627"⟩, ⟨528, "DU/2011/112"⟩, ⟨551, "DU/1999/636"⟩, ⟨552, "DU/1997/555"⟩, ⟨567, "DU/2011/112"⟩, ⟨596, "DU/2024/1907"⟩, ⟨675, "DU/2000/718"⟩, ⟨708, "DU/1985/60"⟩, ⟨719, "DU/1985/60"⟩, ⟨731, "DU/2000/985"⟩, ⟨840, "DU/1998/578"⟩, ⟨841, "DU/1998/578"⟩, ⟨870, "DU/1960/168"⟩, ⟨882, "DU/1960/168"⟩, ⟨900, "DU/1997/679"⟩, ⟨901, "DU/2008/1458"⟩, ⟨921, "DU/2025/1436"⟩, ⟨923, "DU/2026/252"⟩, ⟨927, "DU/2023/1688"⟩, ⟨933, "DU/1990/191"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_95
