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
  | "DU/1997/926" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1964/296"⟩, ⟨65, "DU/2006/1592"⟩, ⟨100, "DU/1997/926"⟩, ⟨101, "DU/2000/1037"⟩, ⟨115, "DU/2020/2320"⟩, ⟨222, "DU/2005/565"⟩, ⟨244, "DU/1964/93"⟩, ⟨245, "DU/1920/178"⟩, ⟨349, "DU/2001/1198"⟩, ⟨354, "DU/2019/2019"⟩, ⟨379, "DU/1960/168"⟩, ⟨388, "DU/2002/1679"⟩, ⟨458, "DU/1960/168"⟩, ⟨495, "DU/2019/2019"⟩, ⟨580, "DU/1960/168"⟩, ⟨644, "DU/2018/1629"⟩, ⟨666, "DU/1964/296"⟩, ⟨679, "DU/2010/1427"⟩, ⟨684, "DU/2010/1427"⟩, ⟨685, "DU/2010/1427"⟩, ⟨686, "DU/2010/1427"⟩, ⟨716, "DU/1920/178"⟩, ⟨727, "DU/2005/1459"⟩, ⟨728, "DU/2014/1585"⟩, ⟨729, "DU/2021/1177"⟩, ⟨730, "DU/2021/1177"⟩, ⟨731, "DU/2021/1177"⟩, ⟨733, "DU/2001/733"⟩, ⟨766, "DU/1920/178"⟩, ⟨792, "DU/1964/296"⟩, ⟨829, "DU/1964/296"⟩, ⟨829, "DU/2005/1398"⟩, ⟨833, "DU/1964/296"⟩, ⟨847, "DU/1964/296"⟩, ⟨866, "DU/2018/1629"⟩, ⟨957, "DU/1920/178"⟩, ⟨971, "DU/1983/173"⟩, ⟨978, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_91
