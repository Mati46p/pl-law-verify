import PlLaw.Ext

/-! DU/2021/2328: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2328
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2016/2001" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/821" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1130" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1212" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2008" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2076" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/2257" => .uchylony
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/450" => .uchylony
  | "DU/2021/457" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/854" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨18, "DU/2021/1981"⟩, ⟨18, "DU/2021/2052"⟩, ⟨18, "DU/2021/2262"⟩, ⟨18, "DU/2021/2289"⟩, ⟨18, "DU/1964/296"⟩, ⟨23, "DU/2021/2052"⟩, ⟨23, "DU/2021/2269"⟩, ⟨23, "DU/1971/114"⟩, ⟨41, "DU/1991/350"⟩, ⟨42, "DU/2021/802"⟩, ⟨42, "DU/2021/1005"⟩, ⟨42, "DU/2021/1595"⟩, ⟨42, "DU/1994/627"⟩, ⟨43, "DU/2021/1598"⟩, ⟨43, "DU/2021/2076"⟩, ⟨43, "DU/2021/2105"⟩, ⟨43, "DU/2021/2262"⟩, ⟨43, "DU/1997/926"⟩, ⟨44, "DU/2021/1005"⟩, ⟨44, "DU/2021/1595"⟩, ⟨44, "DU/2001/1148"⟩, ⟨47, "DU/2021/1177"⟩, ⟨47, "DU/2003/1152"⟩, ⟨56, "DU/2005/1398"⟩, ⟨57, "DU/2021/1997"⟩, ⟨57, "DU/2021/2269"⟩, ⟨57, "DU/2011/151"⟩, ⟨70, "DU/1997/602"⟩, ⟨76, "DU/2021/159"⟩, ⟨76, "DU/2021/1006"⟩, ⟨76, "DU/2021/1981"⟩, ⟨76, "DU/2011/887"⟩, ⟨77, "DU/2015/541"⟩, ⟨77, "DU/2015/2183"⟩, ⟨77, "DU/2016/2001"⟩, ⟨77, "DU/2018/957"⟩, ⟨77, "DU/2021/1997"⟩, ⟨78, "DU/2021/2140"⟩, ⟨78, "DU/2015/1844"⟩, ⟨83, "DU/2018/957"⟩, ⟨83, "DU/2019/730"⟩, ⟨83, "DU/2020/1517"⟩, ⟨83, "DU/2021/1997"⟩, ⟨89, "DU/2021/1177"⟩, ⟨89, "DU/2021/2328"⟩, ⟨89, "DU/2003/1152"⟩, ⟨98, "DU/2021/2140"⟩, ⟨98, "DU/2021/2328"⟩, ⟨98, "DU/2015/1844"⟩, ⟨107, "DU/2003/1152"⟩, ⟨125, "DU/2021/2052"⟩, ⟨125, "DU/2021/2269"⟩, ⟨125, "DU/2021/2328"⟩, ⟨125, "DU/1971/114"⟩, ⟨128, "DU/2015/1844"⟩, ⟨129, "DU/2020/1517"⟩, ⟨129, "DU/2021/1023"⟩, ⟨129, "DU/2021/2054"⟩, ⟨129, "DU/1997/553"⟩, ⟨130, "DU/1971/114"⟩, ⟨134, "DU/1997/553"⟩, ⟨139, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/450"⟩, ⟨18, "DU/2021/1805"⟩, ⟨18, "DU/2021/2270"⟩, ⟨23, "DU/2021/2008"⟩, ⟨41, "DU/2021/1128"⟩, ⟨42, "DU/2020/2268"⟩, ⟨43, "DU/2021/1540"⟩, ⟨44, "DU/2021/457"⟩, ⟨47, "DU/2021/854"⟩, ⟨56, "DU/2021/2257"⟩, ⟨57, "DU/2021/1212"⟩, ⟨76, "DU/2020/821"⟩, ⟨76, "DU/2021/2270"⟩, ⟨78, "DU/2021/1130"⟩, ⟨89, "DU/2021/854"⟩, ⟨98, "DU/2021/1130"⟩, ⟨125, "DU/2021/2008"⟩, ⟨129, "DU/2020/1444"⟩, ⟨139, "DU/2021/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2328
