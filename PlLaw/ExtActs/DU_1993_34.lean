import PlLaw.Ext

/-! DU/1993/34: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_34
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/307" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/275" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/160" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/250" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2016/649" => .uchylony
  | "DU/2017/2070" => .uchylony
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2017/823" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1689" => .uchylony
  | "DU/2020/2050" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/805" => .uchylony
  | "DU/2020/851" => .uchylony
  | "DU/2021/1119" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/1676" => .obowiazujacy
  | "DU/2021/1977" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/275" => .uchylony
  | "DU/2021/276" => .uchylony
  | "DU/2021/576" => .uchylony
  | "DU/2022/1066" => .uchylony
  | "DU/2022/1095" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1327" => .uchylony
  | "DU/2022/1344" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/218" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/501" => .obowiazujacy
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/857" => .obowiazujacy
  | "DU/2022/884" => .uchylony
  | "DU/2022/888" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1993/34"⟩, ⟨1, "DU/2021/1676"⟩, ⟨2, "DU/2022/857"⟩, ⟨4, "DU/2021/1676"⟩, ⟨5, "DU/2022/857"⟩, ⟨35, "DU/2021/2105"⟩, ⟨35, "DU/2021/2106"⟩, ⟨35, "DU/2022/1488"⟩, ⟨35, "DU/1994/591"⟩, ⟨35, "DU/2018/649"⟩, ⟨57, "DU/2007/1206"⟩, ⟨58, "DU/2007/1206"⟩, ⟨81, "DU/2018/649"⟩, ⟨96, "DU/1964/93"⟩, ⟨99, "DU/1964/93"⟩, ⟨101, "DU/2021/2105"⟩, ⟨101, "DU/2022/24"⟩, ⟨101, "DU/2022/974"⟩, ⟨101, "DU/2022/1570"⟩, ⟨101, "DU/2018/646"⟩, ⟨103, "DU/2002/1204"⟩, ⟨104, "DU/2022/501"⟩, ⟨118, "DU/2005/728"⟩, ⟨132, "DU/2005/1111"⟩, ⟨200, "DU/2022/655"⟩, ⟨200, "DU/2022/835"⟩, ⟨200, "DU/2018/723"⟩, ⟨202, "DU/2007/331"⟩, ⟨208, "DU/2005/141"⟩, ⟨236, "DU/1995/160"⟩, ⟨236, "DU/2004/250"⟩, ⟨253, "DU/2007/331"⟩, ⟨280, "DU/1996/55"⟩, ⟨281, "DU/2021/2469"⟩, ⟨281, "DU/2022/24"⟩, ⟨281, "DU/2022/218"⟩, ⟨281, "DU/1982/230"⟩, ⟨283, "DU/2021/2120"⟩, ⟨283, "DU/2022/830"⟩, ⟨283, "DU/2022/974"⟩, ⟨283, "DU/2022/1095"⟩, ⟨283, "DU/2022/1344"⟩, ⟨283, "DU/2001/1381"⟩, ⟨284, "DU/2022/1301"⟩, ⟨284, "DU/2009/1540"⟩, ⟨285, "DU/2021/2469"⟩, ⟨285, "DU/2022/763"⟩, ⟨285, "DU/2022/764"⟩, ⟨285, "DU/2005/1485"⟩, ⟨286, "DU/2017/2111"⟩, ⟨390, "DU/2005/728"⟩, ⟨487, "DU/2007/331"⟩, ⟨511, "DU/2022/1265"⟩, ⟨511, "DU/2003/873"⟩, ⟨517, "DU/2003/507"⟩, ⟨601, "DU/2005/728"⟩, ⟨614, "DU/2005/728"⟩, ⟨616, "DU/1994/591"⟩, ⟨618, "DU/1994/591"⟩, ⟨630, "DU/2005/728"⟩, ⟨732, "DU/1994/591"⟩, ⟨733, "DU/1991/350"⟩, ⟨818, "DU/1997/926"⟩, ⟨827, "DU/2018/646"⟩, ⟨835, "DU/1960/168"⟩, ⟨842, "DU/2011/903"⟩, ⟨936, "DU/2018/723"⟩, ⟨938, "DU/2007/331"⟩, ⟨969, "DU/2018/646"⟩, ⟨970, "DU/2010/675"⟩, ⟨1013, "DU/2018/723"⟩, ⟨1015, "DU/2007/331"⟩, ⟨1069, "DU/2002/1204"⟩, ⟨1073, "DU/1964/296"⟩, ⟨1116, "DU/1964/296"⟩, ⟨1117, "DU/1960/168"⟩, ⟨1141, "DU/1991/464"⟩, ⟨1143, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/805"⟩, ⟨35, "DU/2021/217"⟩, ⟨35, "DU/2022/470"⟩, ⟨57, "DU/2017/2070"⟩, ⟨101, "DU/2021/162"⟩, ⟨103, "DU/2020/344"⟩, ⟨104, "DU/2021/576"⟩, ⟨104, "DU/2004/1800"⟩, ⟨118, "DU/2020/1689"⟩, ⟨132, "DU/2022/1066"⟩, ⟨200, "DU/2022/593"⟩, ⟨202, "DU/2021/275"⟩, ⟨208, "DU/2017/823"⟩, ⟨280, "DU/2021/276"⟩, ⟨281, "DU/2021/1119"⟩, ⟨283, "DU/2021/1977"⟩, ⟨284, "DU/2022/888"⟩, ⟨285, "DU/2020/2050"⟩, ⟨511, "DU/2022/1327"⟩, ⟨517, "DU/2020/851"⟩, ⟨542, "DU/2004/1800"⟩, ⟨549, "DU/2004/1800"⟩, ⟨728, "DU/2004/1800"⟩, ⟨729, "DU/2004/1800"⟩, ⟨733, "DU/2021/1128"⟩, ⟨763, "DU/2004/1800"⟩, ⟨765, "DU/2004/1800"⟩, ⟨785, "DU/2004/1800"⟩, ⟨818, "DU/2021/1540"⟩, ⟨842, "DU/2016/649"⟩, ⟨970, "DU/2022/884"⟩, ⟨1141, "DU/1991/127"⟩, ⟨1141, "DU/1991/446"⟩, ⟨1141, "DU/1985/99"⟩, ⟨1155, "DU/1960/307"⟩, ⟨1155, "DU/1984/275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_34
