import PlLaw.Ext

/-! DU/2019/2217: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2217
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1771" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1906" => .uchylony
  | "DU/2018/2014" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2286" => .uchylony
  | "DU/2018/483" => .uchylony
  | "DU/2019/1074" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1421" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1474" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/1871" => .uchylony
  | "DU/2019/1885" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2089" => .obowiazujacy
  | "DU/2019/2144" => .uchylony
  | "DU/2019/2146" => .uchylony
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/243" => .uchylony
  | "DU/2019/298" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/381" => .uchylony
  | "DU/2019/498" => .uchylony
  | "DU/2019/505" => .uchylony
  | "DU/2019/623" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/795" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | "DU/2019/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1655"⟩, ⟨0, "DU/2019/1798"⟩, ⟨0, "DU/2005/1539"⟩, ⟨181, "DU/2019/1655"⟩, ⟨181, "DU/2019/1798"⟩, ⟨181, "DU/2019/2217"⟩, ⟨181, "DU/1964/296"⟩, ⟨181, "DU/2005/1539"⟩, ⟨181, "DU/2005/1538"⟩, ⟨182, "DU/1992/86"⟩, ⟨183, "DU/2018/2244"⟩, ⟨183, "DU/2019/730"⟩, ⟨183, "DU/2019/1123"⟩, ⟨183, "DU/2019/2020"⟩, ⟨183, "DU/1994/627"⟩, ⟨188, "DU/2018/2215"⟩, ⟨188, "DU/2019/1074"⟩, ⟨188, "DU/2019/1474"⟩, ⟨188, "DU/2019/1495"⟩, ⟨188, "DU/1997/934"⟩, ⟨192, "DU/2018/2243"⟩, ⟨192, "DU/1997/940"⟩, ⟨193, "DU/1997/939"⟩, ⟨195, "DU/2005/1539"⟩, ⟨202, "DU/2019/1543"⟩, ⟨202, "DU/2019/1655"⟩, ⟨202, "DU/2019/1798"⟩, ⟨202, "DU/2000/1037"⟩, ⟨223, "DU/2019/912"⟩, ⟨223, "DU/2019/1495"⟩, ⟨223, "DU/2019/1655"⟩, ⟨223, "DU/2019/1802"⟩, ⟨223, "DU/2019/2089"⟩, ⟨223, "DU/2003/535"⟩, ⟨224, "DU/2003/594"⟩, ⟨225, "DU/2004/1546"⟩, ⟨227, "DU/2019/875"⟩, ⟨314, "DU/2005/1537"⟩, ⟨324, "DU/2005/1538"⟩, ⟨428, "DU/2019/326"⟩, ⟨428, "DU/2019/730"⟩, ⟨428, "DU/2019/875"⟩, ⟨428, "DU/2019/1571"⟩, ⟨428, "DU/2006/1119"⟩, ⟨433, "DU/2018/2243"⟩, ⟨433, "DU/2019/1572"⟩, ⟨433, "DU/2019/1655"⟩, ⟨433, "DU/2019/1798"⟩, ⟨433, "DU/2015/238"⟩, ⟨449, "DU/2019/326"⟩, ⟨449, "DU/2019/912"⟩, ⟨449, "DU/2019/1655"⟩, ⟨449, "DU/2019/1802"⟩, ⟨449, "DU/2019/2089"⟩, ⟨449, "DU/2015/978"⟩, ⟨450, "DU/2019/730"⟩, ⟨450, "DU/2015/1844"⟩, ⟨467, "DU/2016/1202"⟩, ⟨468, "DU/2019/730"⟩, ⟨468, "DU/2019/1495"⟩, ⟨468, "DU/2019/1655"⟩, ⟨468, "DU/2019/1798"⟩, ⟨468, "DU/2019/2020"⟩, ⟨468, "DU/2016/996"⟩, ⟨476, "DU/2017/819"⟩, ⟨476, "DU/2018/2245"⟩, ⟨480, "DU/2019/1571"⟩, ⟨480, "DU/2019/2200"⟩, ⟨480, "DU/2017/1089"⟩, ⟨481, "DU/2018/1130"⟩, ⟨481, "DU/2019/1572"⟩, ⟨482, "DU/2018/2243"⟩, ⟨482, "DU/2019/875"⟩, ⟨483, "DU/2019/1655"⟩, ⟨483, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/623"⟩, ⟨181, "DU/2019/1460"⟩, ⟨181, "DU/2019/623"⟩, ⟨182, "DU/2019/865"⟩, ⟨183, "DU/2018/2014"⟩, ⟨188, "DU/2018/1906"⟩, ⟨192, "DU/2016/1771"⟩, ⟨193, "DU/2018/2187"⟩, ⟨202, "DU/2019/505"⟩, ⟨223, "DU/2019/498"⟩, ⟨224, "DU/2019/2144"⟩, ⟨225, "DU/2018/1355"⟩, ⟨311, "DU/2019/2146"⟩, ⟨314, "DU/2019/1871"⟩, ⟨324, "DU/2018/2286"⟩, ⟨428, "DU/2019/298"⟩, ⟨433, "DU/2018/483"⟩, ⟨449, "DU/2019/243"⟩, ⟨450, "DU/2019/381"⟩, ⟨467, "DU/2019/1885"⟩, ⟨468, "DU/2019/795"⟩, ⟨480, "DU/2019/1421"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2217
