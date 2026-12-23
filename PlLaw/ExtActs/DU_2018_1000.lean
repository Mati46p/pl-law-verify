import PlLaw.Ext

/-! DU/2018/1000: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1000
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1984/24"⟩, ⟨31, "DU/1960/168"⟩, ⟨45, "DU/2009/1240"⟩, ⟨46, "DU/2002/676"⟩, ⟨51, "DU/1960/168"⟩, ⟨53, "DU/1960/168"⟩, ⟨79, "DU/2016/542"⟩, ⟨150, "DU/1998/1118"⟩, ⟨158, "DU/1960/168"⟩, ⟨230, "DU/1971/114"⟩, ⟨230, "DU/2001/1148"⟩, ⟨298, "DU/2018/1668"⟩, ⟨321, "DU/1998/1118"⟩, ⟨323, "DU/1974/141"⟩, ⟨351, "DU/1960/168"⟩, ⟨352, "DU/1960/168"⟩, ⟨359, "DU/1960/168"⟩, ⟨360, "DU/1960/168"⟩, ⟨368, "DU/1960/168"⟩, ⟨369, "DU/1960/168"⟩, ⟨372, "DU/1960/168"⟩, ⟨374, "DU/1960/168"⟩, ⟨385, "DU/2002/1270"⟩, ⟨448, "DU/1964/93"⟩, ⟨449, "DU/1997/553"⟩, ⟨459, "DU/2005/565"⟩, ⟨467, "DU/2011/1039"⟩, ⟨471, "DU/1960/168"⟩, ⟨498, "DU/1964/93"⟩, ⟨504, "DU/2002/1270"⟩, ⟨505, "DU/2002/1270"⟩, ⟨509, "DU/1964/296"⟩, ⟨511, "DU/1964/296"⟩, ⟨521, "DU/2009/1240"⟩, ⟨524, "DU/2009/1240"⟩, ⟨529, "DU/2021/2333"⟩, ⟨534, "DU/1997/926"⟩, ⟨543, "DU/1960/168"⟩, ⟨610, "DU/1960/168"⟩, ⟨626, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨650, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1000
