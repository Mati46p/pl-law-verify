import PlLaw.Ext

/-! DU/2003/2221: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2221
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2002/2019" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1688" => .uchylony
  | "DU/2022/2101" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/2461" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2023/177" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/287" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/533" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/773" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2003/2221"⟩, ⟨1, "DU/2023/412"⟩, ⟨2, "DU/2023/533"⟩, ⟨3, "DU/2023/588"⟩, ⟨5, "DU/2023/412"⟩, ⟨6, "DU/2023/533"⟩, ⟨7, "DU/2023/588"⟩, ⟨21, "DU/1960/168"⟩, ⟨96, "DU/2023/412"⟩, ⟨96, "DU/2004/386"⟩, ⟨222, "DU/1995/439"⟩, ⟨244, "DU/2004/386"⟩, ⟨313, "DU/2004/386"⟩, ⟨335, "DU/2022/2185"⟩, ⟨335, "DU/2022/2254"⟩, ⟨335, "DU/2023/177"⟩, ⟨335, "DU/2023/412"⟩, ⟨335, "DU/2023/588"⟩, ⟨335, "DU/2001/44"⟩, ⟨336, "DU/2001/44"⟩, ⟨368, "DU/2001/44"⟩, ⟨369, "DU/2001/44"⟩, ⟨370, "DU/2023/641"⟩, ⟨370, "DU/2023/803"⟩, ⟨370, "DU/2018/646"⟩, ⟨424, "DU/2001/44"⟩, ⟨480, "DU/2022/1504"⟩, ⟨480, "DU/2022/2461"⟩, ⟨480, "DU/1998/1118"⟩, ⟨486, "DU/2001/44"⟩, ⟨496, "DU/1997/926"⟩, ⟨496, "DU/1960/168"⟩, ⟨497, "DU/2023/588"⟩, ⟨497, "DU/2022/1370"⟩, ⟨497, "DU/2023/412"⟩, ⟨507, "DU/2002/2019"⟩, ⟨507, "DU/2003/2221"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2101"⟩, ⟨96, "DU/2023/287"⟩, ⟨222, "DU/2023/773"⟩, ⟨335, "DU/2022/1688"⟩, ⟨370, "DU/2023/221"⟩, ⟨480, "DU/2022/504"⟩, ⟨496, "DU/2022/2651"⟩, ⟨507, "DU/2001/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2221
