import PlLaw.Ext

/-! DU/2021/36: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_36
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/145" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2017/2132" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1392" => .uchylony
  | "DU/2019/2325" => .uchylony
  | "DU/2019/475" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1421" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1662" => .uchylony
  | "DU/2020/1740" => .uchylony
  | "DU/2020/2001" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2299" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/346" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/85" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨58, "DU/2020/2320"⟩, ⟨58, "DU/1964/93"⟩, ⟨66, "DU/1964/93"⟩, ⟨197, "DU/2020/695"⟩, ⟨197, "DU/2020/1298"⟩, ⟨197, "DU/2020/2320"⟩, ⟨197, "DU/1960/168"⟩, ⟨198, "DU/2020/2299"⟩, ⟨198, "DU/2020/2320"⟩, ⟨198, "DU/2002/1270"⟩, ⟨269, "DU/2004/625"⟩, ⟨301, "DU/2020/374"⟩, ⟨301, "DU/2020/695"⟩, ⟨301, "DU/2020/875"⟩, ⟨301, "DU/2020/1086"⟩, ⟨301, "DU/2018/1668"⟩, ⟨315, "DU/2020/568"⟩, ⟨315, "DU/2020/695"⟩, ⟨315, "DU/2020/1517"⟩, ⟨315, "DU/2020/2320"⟩, ⟨315, "DU/2005/565"⟩, ⟨403, "DU/2020/956"⟩, ⟨403, "DU/2020/1423"⟩, ⟨403, "DU/2020/2112"⟩, ⟨403, "DU/2020/2320"⟩, ⟨403, "DU/2001/1148"⟩, ⟨418, "DU/2005/1399"⟩, ⟨419, "DU/2015/266"⟩, ⟨470, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/2020/1740"⟩, ⟨197, "DU/2020/256"⟩, ⟨198, "DU/2019/2325"⟩, ⟨269, "DU/2020/1421"⟩, ⟨301, "DU/2020/85"⟩, ⟨315, "DU/2020/346"⟩, ⟨403, "DU/2020/729"⟩, ⟨405, "DU/2019/475"⟩, ⟨405, "DU/2004/145"⟩, ⟨415, "DU/2020/2001"⟩, ⟨415, "DU/2004/872"⟩, ⟨418, "DU/2020/1662"⟩, ⟨419, "DU/2019/1392"⟩, ⟨470, "DU/2019/869"⟩, ⟨471, "DU/2017/2132"⟩, ⟨471, "DU/2007/921"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_36
