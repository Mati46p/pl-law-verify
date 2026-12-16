import PlLaw.Ext

/-! DU/2023/1860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨48, "DU/2001/1070"⟩, ⟨78, "DU/1997/555"⟩, ⟨111, "DU/1982/124"⟩, ⟨112, "DU/1982/145"⟩, ⟨113, "DU/1990/179"⟩, ⟨114, "DU/1990/462"⟩, ⟨115, "DU/1991/149"⟩, ⟨116, "DU/1996/491"⟩, ⟨117, "DU/1997/557"⟩, ⟨134, "DU/2001/509"⟩, ⟨135, "DU/2001/1353"⟩, ⟨136, "DU/2002/676"⟩, ⟨137, "DU/2002/1270"⟩, ⟨138, "DU/2003/535"⟩, ⟨143, "DU/2005/1398"⟩, ⟨156, "DU/2006/708"⟩, ⟨157, "DU/2006/709"⟩, ⟨158, "DU/2010/523"⟩, ⟨159, "DU/2015/978"⟩, ⟨160, "DU/2016/177"⟩, ⟨198, "DU/2016/904"⟩, ⟨199, "DU/2016/1947"⟩, ⟨200, "DU/2016/2261"⟩, ⟨204, "DU/2018/138"⟩, ⟨205, "DU/2018/770"⟩, ⟨214, "DU/2018/771"⟩, ⟨219, "DU/2020/374"⟩, ⟨223, "DU/2020/2320"⟩, ⟨245, "DU/2022/1700"⟩, ⟨254, "DU/2022/2600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1860
