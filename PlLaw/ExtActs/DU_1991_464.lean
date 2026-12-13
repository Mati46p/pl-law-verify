import PlLaw.Ext

/-! DU/1991/464: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_464
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1958/71" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/250" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1976/122" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/79" => .uchylony
  | "DU/1982/81" => .obowiazujacy
  | "DU/1984/185" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1987/165" => .uchylony
  | "DU/1988/169" => .uchylony
  | "DU/1989/108" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/348" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/190" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/150" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/421" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/80" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1964/93"⟩, ⟨53, "DU/1991/329"⟩, ⟨53, "DU/1991/444"⟩, ⟨53, "DU/1981/122"⟩, ⟨106, "DU/1991/329"⟩, ⟨106, "DU/1991/444"⟩, ⟨106, "DU/1981/122"⟩, ⟨121, "DU/1964/93"⟩, ⟨153, "DU/1964/93"⟩, ⟨165, "DU/1989/178"⟩, ⟨165, "DU/1989/192"⟩, ⟨165, "DU/1990/198"⟩, ⟨188, "DU/1990/198"⟩, ⟨188, "DU/1991/444"⟩, ⟨197, "DU/1964/93"⟩, ⟨205, "DU/1989/348"⟩, ⟨205, "DU/1990/198"⟩, ⟨205, "DU/1958/71"⟩, ⟨208, "DU/1964/93"⟩, ⟨208, "DU/1971/252"⟩, ⟨208, "DU/1982/81"⟩, ⟨208, "DU/1982/147"⟩, ⟨208, "DU/1982/210"⟩, ⟨208, "DU/1989/11"⟩, ⟨208, "DU/1990/198"⟩, ⟨208, "DU/1990/321"⟩, ⟨209, "DU/1990/198"⟩, ⟨209, "DU/1990/253"⟩, ⟨209, "DU/1991/425"⟩, ⟨210, "DU/1991/24"⟩, ⟨210, "DU/1991/199"⟩, ⟨210, "DU/1991/448"⟩, ⟨214, "DU/1991/329"⟩, ⟨214, "DU/1991/444"⟩, ⟨214, "DU/1981/122"⟩, ⟨218, "DU/1982/81"⟩, ⟨219, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨53, "DU/1991/80"⟩, ⟨106, "DU/1991/80"⟩, ⟨110, "DU/1990/298"⟩, ⟨110, "DU/1991/253"⟩, ⟨165, "DU/1987/165"⟩, ⟨165, "DU/1989/57"⟩, ⟨165, "DU/1989/108"⟩, ⟨165, "DU/1990/19"⟩, ⟨165, "DU/1990/190"⟩, ⟨165, "DU/1974/84"⟩, ⟨188, "DU/1982/79"⟩, ⟨188, "DU/1984/185"⟩, ⟨188, "DU/1988/169"⟩, ⟨188, "DU/1991/446"⟩, ⟨208, "DU/1976/122"⟩, ⟨208, "DU/1984/242"⟩, ⟨208, "DU/1985/99"⟩, ⟨208, "DU/1990/464"⟩, ⟨209, "DU/1990/506"⟩, ⟨210, "DU/1991/450"⟩, ⟨214, "DU/1991/80"⟩, ⟨219, "DU/1971/250"⟩, ⟨219, "DU/1975/91"⟩, ⟨221, "DU/1991/194"⟩, ⟨221, "DU/1985/170"⟩, ⟨222, "DU/1991/18"⟩, ⟨222, "DU/1991/150"⟩, ⟨222, "DU/1991/421"⟩, ⟨223, "DU/1991/127"⟩, ⟨223, "DU/1991/446"⟩, ⟨223, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_464
