import PlLaw.Ext

/-! DU/2007/590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2016/904"⟩, ⟨49, "DU/2001/627"⟩, ⟨117, "DU/2018/1560"⟩, ⟨165, "DU/1997/943"⟩, ⟨178, "DU/2009/1240"⟩, ⟨191, "DU/1960/168"⟩, ⟨204, "DU/2002/1270"⟩, ⟨205, "DU/2002/1270"⟩, ⟨222, "DU/2019/2019"⟩, ⟨228, "DU/2019/2019"⟩, ⟨306, "DU/2018/1560"⟩, ⟨426, "DU/2015/1485"⟩, ⟨427, "DU/2001/627"⟩, ⟨483, "DU/2015/1485"⟩, ⟨490, "DU/2024/1221"⟩, ⟨528, "DU/2025/1795"⟩, ⟨531, "DU/2025/1795"⟩, ⟨535, "DU/1999/549"⟩, ⟨537, "DU/2025/1795"⟩, ⟨547, "DU/2009/1240"⟩, ⟨547, "DU/2024/1572"⟩, ⟨553, "DU/2002/558"⟩, ⟨559, "DU/2024/1473"⟩, ⟨564, "DU/2024/834"⟩, ⟨565, "DU/2024/1907"⟩, ⟨567, "DU/2024/1222"⟩, ⟨569, "DU/2025/1795"⟩, ⟨572, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_590
