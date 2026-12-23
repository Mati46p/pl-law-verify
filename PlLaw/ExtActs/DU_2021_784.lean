import PlLaw.Ext

/-! DU/2021/784: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_784
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1380" => .uchylony
  | "DU/2018/1537" => .uchylony
  | "DU/2018/908" => .uchylony
  | "DU/2019/1073" => .uchylony
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2019/861" => .obowiazujacy
  | "DU/2020/1043" => .uchylony
  | "DU/2020/1064" => .uchylony
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/1363" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1463" => .uchylony
  | "DU/2020/1866" => .uchylony
  | "DU/2020/1970" => .uchylony
  | "DU/2020/2018" => .uchylony
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/2147" => .uchylony
  | "DU/2020/2309" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/234" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/247" => .uchylony
  | "DU/2021/282" => .obowiazujacy
  | "DU/2021/428" => .uchylony
  | "DU/2021/484" => .uchylony
  | "DU/2021/623" => .uchylony
  | "DU/2021/624" => .uchylony
  | "DU/2021/741" => .uchylony
  | "DU/2021/777" => .uchylony
  | "DU/2021/779" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1227"⟩, ⟨6, "DU/2019/861"⟩, ⟨6, "DU/1982/80"⟩, ⟨7, "DU/2020/2338"⟩, ⟨7, "DU/1991/444"⟩, ⟨8, "DU/2020/2127"⟩, ⟨8, "DU/2020/2320"⟩, ⟨8, "DU/2021/11"⟩, ⟨8, "DU/2021/234"⟩, ⟨8, "DU/2021/282"⟩, ⟨8, "DU/1994/414"⟩, ⟨22, "DU/2001/18"⟩, ⟨25, "DU/2002/1112"⟩, ⟨28, "DU/2003/717"⟩, ⟨29, "DU/2020/1378"⟩, ⟨29, "DU/2020/1778"⟩, ⟨29, "DU/2021/780"⟩, ⟨29, "DU/2003/789"⟩, ⟨36, "DU/2003/721"⟩, ⟨44, "DU/2008/865"⟩, ⟨47, "DU/2020/471"⟩, ⟨47, "DU/2020/2380"⟩, ⟨47, "DU/2021/11"⟩, ⟨47, "DU/2009/340"⟩, ⟨55, "DU/2021/234"⟩, ⟨55, "DU/2009/700"⟩, ⟨65, "DU/2010/675"⟩, ⟨66, "DU/2010/963"⟩, ⟨76, "DU/2020/1339"⟩, ⟨76, "DU/2020/2320"⟩, ⟨76, "DU/2021/234"⟩, ⟨76, "DU/2011/981"⟩, ⟨84, "DU/2019/2020"⟩, ⟨84, "DU/2011/789"⟩, ⟨94, "DU/2013/21"⟩, ⟨97, "DU/2015/1265"⟩, ⟨108, "DU/2019/2020"⟩, ⟨108, "DU/2017/820"⟩, ⟨116, "DU/2017/1566"⟩, ⟨120, "DU/2020/1378"⟩, ⟨120, "DU/2018/1089"⟩, ⟨129, "DU/2021/234"⟩, ⟨129, "DU/2019/630"⟩, ⟨139, "DU/2019/1589"⟩, ⟨139, "DU/2019/2020"⟩, ⟨139, "DU/2020/471"⟩, ⟨148, "DU/2019/1924"⟩, ⟨158, "DU/2021/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/247"⟩, ⟨6, "DU/2018/908"⟩, ⟨7, "DU/2020/1463"⟩, ⟨8, "DU/2020/1333"⟩, ⟨22, "DU/2021/623"⟩, ⟨25, "DU/2020/1970"⟩, ⟨28, "DU/2021/741"⟩, ⟨29, "DU/2020/1043"⟩, ⟨36, "DU/2020/1363"⟩, ⟨44, "DU/2020/2018"⟩, ⟨47, "DU/2018/1380"⟩, ⟨55, "DU/2020/1866"⟩, ⟨65, "DU/2021/777"⟩, ⟨66, "DU/2021/484"⟩, ⟨76, "DU/2020/1064"⟩, ⟨84, "DU/2018/1537"⟩, ⟨94, "DU/2021/779"⟩, ⟨97, "DU/2021/428"⟩, ⟨108, "DU/2019/1073"⟩, ⟨116, "DU/2021/624"⟩, ⟨120, "DU/2020/234"⟩, ⟨129, "DU/2020/2309"⟩, ⟨148, "DU/2020/2147"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_784
