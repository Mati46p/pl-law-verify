import PlLaw.Ext

/-! DU/2023/1972: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1972
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/332" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2004/2135"⟩, ⟨30, "DU/2016/65"⟩, ⟨32, "DU/2016/65"⟩, ⟨38, "DU/2005/565"⟩, ⟨42, "DU/2011/657"⟩, ⟨51, "DU/2016/1579"⟩, ⟨69, "DU/2001/1381"⟩, ⟨74, "DU/2011/654"⟩, ⟨75, "DU/2001/1381"⟩, ⟨107, "DU/2011/654"⟩, ⟨108, "DU/2001/1381"⟩, ⟨113, "DU/2016/65"⟩, ⟨131, "DU/2005/565"⟩, ⟨146, "DU/1960/168"⟩, ⟨159, "DU/2001/1381"⟩, ⟨173, "DU/2011/654"⟩, ⟨174, "DU/2011/654"⟩, ⟨181, "DU/2009/417"⟩, ⟨196, "DU/2017/599"⟩, ⟨391, "DU/2018/646"⟩, ⟨425, "DU/1974/141"⟩, ⟨500, "DU/1997/555"⟩, ⟨597, "DU/2002/1679"⟩, ⟨600, "DU/1966/151"⟩, ⟨632, "DU/1966/151"⟩, ⟨637, "DU/1964/296"⟩, ⟨657, "DU/1997/555"⟩, ⟨658, "DU/1997/553"⟩, ⟨681, "DU/1974/141"⟩, ⟨690, "DU/1974/141"⟩, ⟨699, "DU/2001/1148"⟩, ⟨713, "DU/2017/599"⟩, ⟨730, "DU/2017/599"⟩, ⟨731, "DU/2017/599"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨734, "DU/1950/332"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1972
