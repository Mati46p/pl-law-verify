import PlLaw.Ext

/-! DU/1991/91: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_91
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1064" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2025/1669" => .obowiazujacy
  | "DU/2025/1793" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | "DU/2026/370" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1964/296"⟩, ⟨62, "DU/2006/1592"⟩, ⟨73, "DU/1998/887"⟩, ⟨94, "DU/1997/926"⟩, ⟨95, "DU/2000/1037"⟩, ⟨110, "DU/2020/2320"⟩, ⟨217, "DU/2005/565"⟩, ⟨238, "DU/1964/93"⟩, ⟨239, "DU/1920/178"⟩, ⟨343, "DU/2001/1198"⟩, ⟨348, "DU/2019/2019"⟩, ⟨373, "DU/1960/168"⟩, ⟨382, "DU/2002/1679"⟩, ⟨453, "DU/1960/168"⟩, ⟨490, "DU/2019/2019"⟩, ⟨576, "DU/1960/168"⟩, ⟨642, "DU/2018/1629"⟩, ⟨664, "DU/1964/296"⟩, ⟨677, "DU/2010/1427"⟩, ⟨683, "DU/2010/1427"⟩, ⟨684, "DU/2010/1427"⟩, ⟨685, "DU/2010/1427"⟩, ⟨715, "DU/1920/178"⟩, ⟨726, "DU/2005/1459"⟩, ⟨727, "DU/2014/1585"⟩, ⟨728, "DU/2021/1177"⟩, ⟨729, "DU/2021/1177"⟩, ⟨730, "DU/2021/1177"⟩, ⟨732, "DU/2001/733"⟩, ⟨762, "DU/1920/178"⟩, ⟨788, "DU/1964/296"⟩, ⟨826, "DU/1964/296"⟩, ⟨826, "DU/2005/1398"⟩, ⟨828, "DU/1964/296"⟩, ⟨841, "DU/1964/296"⟩, ⟨859, "DU/2018/1629"⟩, ⟨860, "DU/2018/1629"⟩, ⟨951, "DU/1920/178"⟩, ⟨965, "DU/1983/173"⟩, ⟨972, "DU/2000/1037"⟩, ⟨992, "DU/2025/1793"⟩, ⟨993, "DU/2026/370"⟩, ⟨994, "DU/2025/479"⟩, ⟨998, "DU/2026/26"⟩, ⟨1001, "DU/1998/887"⟩, ⟨1003, "DU/2025/1669"⟩, ⟨1016, "DU/2026/176"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1001, "DU/1997/153"⟩, ⟨1010, "DU/1998/1064"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_91
