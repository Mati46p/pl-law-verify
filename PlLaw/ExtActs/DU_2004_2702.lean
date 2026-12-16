import PlLaw.Ext

/-! DU/2004/2702: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2702
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2017/1505" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1600" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/1987" => .uchylony
  | "DU/2018/2077" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2019/150" => .obowiazujacy
  | "DU/2019/39" => .obowiazujacy
  | "DU/2019/679" => .obowiazujacy
  | "DU/2019/694" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/752" => .obowiazujacy
  | "DU/2019/858" => .obowiazujacy
  | "DU/2019/870" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/2702"⟩, ⟨1, "DU/2018/1669"⟩, ⟨2, "DU/2019/730"⟩, ⟨4, "DU/2018/1669"⟩, ⟨5, "DU/2019/730"⟩, ⟨126, "DU/2018/2245"⟩, ⟨126, "DU/2019/39"⟩, ⟨126, "DU/2019/730"⟩, ⟨126, "DU/2019/752"⟩, ⟨126, "DU/1998/1118"⟩, ⟨132, "DU/2018/2077"⟩, ⟨132, "DU/2019/730"⟩, ⟨132, "DU/2019/858"⟩, ⟨132, "DU/2019/870"⟩, ⟨132, "DU/2018/2192"⟩, ⟨132, "DU/2018/2193"⟩, ⟨132, "DU/2018/2227"⟩, ⟨132, "DU/2018/2354"⟩, ⟨132, "DU/2019/694"⟩, ⟨132, "DU/1997/553"⟩, ⟨132, "DU/1999/930"⟩, ⟨151, "DU/2018/2399"⟩, ⟨151, "DU/2019/150"⟩, ⟨151, "DU/2019/679"⟩, ⟨151, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2017/1505"⟩, ⟨126, "DU/2018/1270"⟩, ⟨132, "DU/2018/1600"⟩, ⟨132, "DU/2018/1958"⟩, ⟨151, "DU/2018/1987"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2702
