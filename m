Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C55606A330
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hIACVNdX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflbm2VbZz3bsZ;
	Thu, 03 Dec 2026 04:48:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796233700;
	cv=none; b=H72yWVqg82AyAqw9mY+9wdPx40LMKvHa7p4ZF1vyyLqeqTzE5CUXyH0fXyzNAFEN1Vn2uYOY2/1aETkGKU2ogX69mhBp95y5nfOLDcXXtwROWz8fHvroQQZaAbqot6h+3UovjgRTqETHe0Kt4UynKeGfNaj29vXAldopVcUdYnnkxNkI4UJZcjQanNLmGbS9jl4k2zAloI8IVkGTXe+aZd5516/v1njJvndZozIc0hz4FhSGfozBjAcagAjiK7gXE8Wv3/9GKz19RZmzsl3vNSazf+HpQ3Rp1ZDdwFB1K3vmpc6IhomYeVvekZxEKp20AHGRszMj2RYXa1eJE2J8/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796233700; c=relaxed/relaxed;
	bh=IYj0vjOsvrmyQ+fxYJsDGHnakLg6hVw6FjkGc+bcmX4=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=AKaan5/8D6stI4BWWVx09pd5PJ0U74p2ErHiZBLqeUAFtkJRIfh3i1mTHepGeAD3i7P91GxozW4Oo3i6qDzEE6Cz8TwsNTHT/KCqm+vN5BpHyX4ZvJtqZrp2IdZhtNlCcQ88oGaUYr8XVAdmomoCIYzRBwNpSkvY3zXiaajISu52/7ozYFFOSYZth/P038t0TpNRrFIv4zN7jlDADo3qkGn/Dq1Dnx/gq7lFFsM0WK97vwFk5Q1+SHGOR16bMxARl94Nj+Dt2Pf0ZkpxK/7AduIvjcPD/Fvae/4+M/NaT8Ki4//lnirxEXE0dVrIWieJPjc/o0KOh7L2ojPpHlAWlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hIACVNdX; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hIACVNdX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflbl4SWTz3bsL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:48:19 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HYavq1271826;
	Wed, 2 Dec 2026 17:48:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IYj0vj
	OsvrmyQ+fxYJsDGHnakLg6hVw6FjkGc+bcmX4=; b=hIACVNdXwMsN67PvHbem4Y
	i34ROP3Q6amWjkH52Et12a6U2mZQEd93hXlGB3LqMhaziJKhdMBcDYM9085gwW06
	H3YvktdxeUj16CSgbqAzwi3Rb4CQm+KCtyCC/iFQ7IZ2MimwHicbUiX3mjap+mYm
	NWN0Z+uxlXowFJg6h9XRBOCcg9lI+JqOQYM5cb2Ue+L1Jl7h8BHFAQ6ma2sCFC2h
	GLmyIDrso+erQ3Y1t8xGN6wv+bISQTGB15fa2nRvaOabErJIbQUh96dZImCFE3qr
	7w8zcJOO8ZVkjV8lGfVRiQ0UE9JOPUEBuFIq5z5lUm+dVpjdZvcQUL/DlkSyzzvQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf438h3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 17:48:12 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HYVRJ3515133;
	Wed, 2 Dec 2026 17:48:11 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w63af-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 17:48:11 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2Hm5up46530966
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 17:48:05 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 32C102004D;
	Wed,  2 Dec 2026 17:48:05 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0880E2004B;
	Wed,  2 Dec 2026 17:48:02 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.21.253])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  2 Dec 2026 17:48:01 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] perf disasm powerpc: handle Power10 prefixed instruction
 continuation lines
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <A431A683-936B-47FB-8760-A3A00662239F@linux.ibm.com>
Date: Wed, 2 Dec 2026 23:17:49 +0530
Cc: Bradley Morgan <bradley.morgan@linux.dev>, acme@kernel.org,
        adrian.hunter@intel.com, hbathini@linux.vnet.ibm.com,
        irogers@google.com, jolsa@kernel.org, linux-perf-users@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
        narnalli@in.ibm.com, tejas05@linux.ibm.com, tshah@linux.ibm.com,
        venkat88@linux.ibm.com, vpuliyal@in.ibm.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <7E45973E-71BC-42F5-80D7-20771AFDD1B4@linux.ibm.com>
References: <20260907051429.29080-1-atrajeev@linux.ibm.com>
 <A6D85F06-F669-4788-A450-01B8DD686197@linux.dev>
 <awyzZTtnXuqGJut1@google.com>
 <A431A683-936B-47FB-8760-A3A00662239F@linux.ibm.com>
To: Namhyung Kim <namhyung@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>,
        tejas05 <tejas05@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX7mPnJSOHch87
 gWCv8GbeOLwqoRYTRQQweQ4f+34y9qf1ZrOLlVWlL6ay77LkWyVi4tM4/vV07FPUSMBCheUR+TZ
 fMoilQGchNXBhS+c6HMBwk2Kbbc/0vo=
X-Proofpoint-ORIG-GUID: Sn2Y-oY3lNJNWD6SUnIQuStehAn9Ktjz
X-Proofpoint-GUID: LPav6vN5fQUHiSL8l7q0V8xEjr32O6QL
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1059dc cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=H4YyE9tOtEaB3WfqefcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfXw9UQc86rnbEr
 wh43v2mBw4diDaOHyhXd89ox2R23KkS5eZ5pPHDoCoFyQg3lebxSVZpy8QjVKMlBI21WwtBA/lH
 LLbN8Y9nPGXP9uDSwxk4NMInAxIePpc6KdLUf3MVLaL/2lUuM+bnlAwMXQlLJGcmCjSm+q9HXCW
 Qzm6NexJTDzrYDZcziqYoPg6nwmnapbxZ9ZJ/bLYt8Gs4eIuFSgPh1sSZBs2ZAdbiS5MZMaZKLo
 x3R4k+ex21Ix+mK/WpPScuX1g1/ucWa/OjJ/3KilZsoOfRb5ErzyI9MndEqsSPS4drGqNvW3276
 SsUz2fjmbBpAMQOeaho8RPOSxywas3zOK8Mt8g7ukbmxpB2AwdnudIwJ8zfIVJ4ip//S5CBl4fn
 els7EogYGqaNo1XNY4fJVj3sSzxephIOfJFjgacv8wvwJOqe3rlaqF8gPaFvhiBxeL0yBKdA5U9
 c0bbdc5HFHEOcNgrU8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020070
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 2 Dec 2026, at 11:38=E2=80=AFAM, Athira Rajeev =
<atrajeev@linux.ibm.com> wrote:
>=20
>=20
>=20
>> On 30 Nov 2026, at 4:51=E2=80=AFAM, Namhyung Kim =
<namhyung@kernel.org> wrote:
>>=20
>> On Sat, Nov 28, 2026 at 12:42:52PM +0000, Bradley Morgan wrote:
>>> On 7 September 2026 06:14:29 BST, Athira Rajeev =
<atrajeev@linux.ibm.com>
>>> wrote:
>>>> Power10 introduces prefixed instructions that are 8 bytes wide.  =
objdump
>>>> emits these as two lines: the first carries both the raw bytes and =
the
>>>> mnemonic, while the second carries only the raw bytes of the second =
word
>>>> with no mnemonic:
>>>>=20
>>>> 1020900c:  0b 00 10 06  pla  r31,757280  # 102c1e2c =
<cctki_vi_ML_CCZ4>
>>>> 10209010:  20 8e e0 3b
>>>>=20
>>>> disasm_line__parse_powerpc() calls disasm_line__parse() on the =
mnemonic
>>>> portion of the line.  disasm_line__parse() returns -1 when the name
>>>> string is empty, which causes disasm_line__new() to return NULL, =
which
>>>> causes symbol__parse_objdump_line() to return -1, which immediately
>>>> breaks the objdump output parsing loop in =
symbol__disassemble_objdump().
>>>>=20
>>>> The result is that annotation of any function containing a prefixed
>>>> instruction stops at the continuation word and all subsequent
>>>> instructions in the function are lost.
>>>>=20
>>>> Fix this by treating an empty mnemonic as a valid case in
>>>> disasm_line__parse_powerpc(): skip the call to disasm_line__parse() =
and
>>>> set the instruction name to an empty heap-allocated string instead,
>>>> allowing parsing to continue to the next line.
>>>>=20
>>>> Reported-by: Narendra Nalli <narnalli@in.ibm.com>
>>>> Reported-by: Vijay Puliyala <vpuliyal@in.ibm.com>
>>>=20
>>> yes, thanks
>>>=20
>>> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>>>=20
>>>=20
>>> Tested-by: Bradley Morgan <bradley.morgan@linux.dev> # Power10
>>=20
>> Thanks!
>>=20
>> Athira, I assume we would send v2 with the new tags as well as fixes =
for
>> issues found by Sashiko.
>=20
> Yes Namhyung,
> I will be sending a V2 addressing the issues found by Sashiko.
>=20
> Thanks Bradley and Tejas for checking the patch.

Hi All,

Latest version is posted here : =
https://lore.kernel.org/linux-perf-users/20261202172048.99786-1-atrajeev@l=
inux.ibm.com/T/#t
Since there is code change and patches are split as 2, I didn=E2=80=99t =
carry the tested by tags from Bradley and Tejas for V3

Bradley, Tejas
Please help to check and test the V3=20

Thanks
Athira
>=20
> Athira
>>=20
>> Thanks,
>> Namhyung



