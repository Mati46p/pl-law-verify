import PlLaw.Ext

/-! DU/2016/437: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_437
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/186" => .uchylony
  | "DU/2013/395" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/1055" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1556" => .obowiazujacy
  | "DU/2014/1778" => .obowiazujacy
  | "DU/2014/253" => .uchylony
  | "DU/2014/502" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1212" => .uchylony
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1855" => .obowiazujacy
  | "DU/2015/1929" => .uchylony
  | "DU/2015/2023" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/355" => .uchylony
  | "DU/2015/396" => .obowiazujacy
  | "DU/2015/553" => .uchylony
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/224" => .uchylony
  | "DU/2016/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨202, "DU/1964/296"⟩, ⟨203, "DU/1982/84"⟩, ⟨204, "DU/1990/179"⟩, ⟨205, "DU/1990/462"⟩, ⟨207, "DU/1997/553"⟩, ⟨237, "DU/1997/557"⟩, ⟨249, "DU/1999/930"⟩, ⟨257, "DU/2001/1070"⟩, ⟨263, "DU/2001/1148"⟩, ⟨269, "DU/2016/147"⟩, ⟨269, "DU/2016/178"⟩, ⟨269, "DU/2001/1353"⟩, ⟨270, "DU/2015/2023"⟩, ⟨270, "DU/2016/147"⟩, ⟨270, "DU/2002/676"⟩, ⟨271, "DU/2015/1844"⟩, ⟨271, "DU/2015/1855"⟩, ⟨271, "DU/2002/1661"⟩, ⟨272, "DU/2005/1398"⟩, ⟨273, "DU/2005/1485"⟩, ⟨274, "DU/2014/502"⟩, ⟨274, "DU/2014/1055"⟩, ⟨274, "DU/2015/1066"⟩, ⟨274, "DU/2015/1224"⟩, ⟨274, "DU/2016/147"⟩, ⟨274, "DU/2006/709"⟩, ⟨275, "DU/2006/708"⟩, ⟨276, "DU/2013/1247"⟩, ⟨276, "DU/2014/1556"⟩, ⟨276, "DU/2014/1778"⟩, ⟨276, "DU/2015/21"⟩, ⟨276, "DU/2015/396"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨202, "DU/2014/101"⟩, ⟨204, "DU/2015/355"⟩, ⟨205, "DU/2014/1402"⟩, ⟨206, "DU/2015/553"⟩, ⟨206, "DU/1991/442"⟩, ⟨249, "DU/2013/186"⟩, ⟨257, "DU/2015/133"⟩, ⟨263, "DU/2013/395"⟩, ⟨269, "DU/2016/96"⟩, ⟨270, "DU/2015/1929"⟩, ⟨271, "DU/2015/1212"⟩, ⟨272, "DU/2014/1025"⟩, ⟨273, "DU/2016/224"⟩, ⟨274, "DU/2014/253"⟩, ⟨275, "DU/2014/1411"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_437
