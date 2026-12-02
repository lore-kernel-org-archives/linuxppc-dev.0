Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D37606A6BF
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i4BD68Pd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfS5d4XRmz2xsW;
	Wed, 02 Dec 2026 17:09:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796191781;
	cv=none; b=JMjt+n0rq4hVSKz955oxJaGr/RXqaSxC03WUEGNsJcM9ZEsBmyB58wQVjLZrJmsSRq5z5rekHymbhdZD1uvpuGhuve6J+LzwlolvWUV1BsZ7DSmI853VCqoz5bK03LS4SAxQLgTolKWCAAqA73NINt7/nLmOVH814qrbF4YtHW6LKRiSEOyFUxQo0p6+4WO4iQcJKG5ulmcR1v4U5uCZMQYzpJb+trtu1/G6nozBQ9Kn2Ll0mgRDj62L29pLkwBxmPHIJrxQVo0GJ81BAKW3YfQ/L2MvhlyREHayvbFgYLe24q4gx+gsoUfnBdQvix5Jmzfm34Q2YZB1zyYMeQEAqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796191781; c=relaxed/relaxed;
	bh=y2OK5ay5i1J/sx8/OZwTTad3yZW4smzvOSidyK4VZGY=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=euEFBSA0VM9tCKcoOlbB/FtNNGrpYoeVakTuMBgkCsugaRpQCC837as7d5Nwyd8hdikUPq0g9Q4/7TE/zDEB8IwRbYoesrhhld4z8PRWDivrxKCQGRG4E+IB0sBsM3FLuAhjY746kAFfDvHnqMim3qMRvMV7f9edsEmUmZkQWIyiG1bjYx8sebx3Jdhn5C9ZFLqpVZGt93m/XTtDnmhTuBEZDF9JFYyz78Ex1f7Z6nXFJb2x1+5kwBT0BJybIhqxrizT+v3piQaHxvs/0u7+m6vNvsfIlqhGvqByY6GE9TlktdzM5VaeTP5tRDuBrJDatg1e5Lp7Xmpy02SYbmtPyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i4BD68Pd; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i4BD68Pd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfS5c6VLzz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 17:09:40 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2351Sa3710824;
	Wed, 2 Dec 2026 06:09:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=y2OK5a
	y5i1J/sx8/OZwTTad3yZW4smzvOSidyK4VZGY=; b=i4BD68Pd47bRE1iZwEvpRZ
	otLOnkwfv8j15/0wYw4+U/1i+r65Mvy2JMNRSVh97Lmd9jDg0XXfdAbqkJSBSKJ3
	gvQxzQdds7OARtoRE+Za/liIFfwArBZXizuLaNpMjXQzLY5uRubv4t8UnHxcSXNI
	ygqqE9R9MByrCZSxAdFMYskpFDQxNtqQsqAkmKPY0fTVlLY/tEZS2ngp6WodBtlw
	UDg2phYTAcb94O6MvE3C6V4iedRHyqdVzvOh11bM3npYHJ6xsusyivOQ2skg4uX6
	2Oex1FgyzxrylJnVNCYyWUqCymxCUIrvhEMlUnusnlRV4pt1yPsyXmSivNI3U+Vg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf40dg5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:09:20 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B234PN33619319;
	Wed, 2 Dec 2026 06:09:19 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv28h8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:09:19 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B269DOW48890244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 06:09:13 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F3EA22004B;
	Wed,  2 Dec 2026 06:09:12 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90DE520040;
	Wed,  2 Dec 2026 06:09:09 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.211.94])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  2 Dec 2026 06:09:09 +0000 (GMT)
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
In-Reply-To: <awyzZTtnXuqGJut1@google.com>
Date: Wed, 2 Dec 2026 11:38:57 +0530
Cc: Bradley Morgan <bradley.morgan@linux.dev>, acme@kernel.org,
        adrian.hunter@intel.com, hbathini@linux.vnet.ibm.com,
        irogers@google.com, jolsa@kernel.org, linux-perf-users@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
        narnalli@in.ibm.com, tejas05@linux.ibm.com, tshah@linux.ibm.com,
        venkat88@linux.ibm.com, vpuliyal@in.ibm.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <A431A683-936B-47FB-8760-A3A00662239F@linux.ibm.com>
References: <20260907051429.29080-1-atrajeev@linux.ibm.com>
 <A6D85F06-F669-4788-A450-01B8DD686197@linux.dev>
 <awyzZTtnXuqGJut1@google.com>
To: Namhyung Kim <namhyung@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX8dsXyQyVJLYE
 0g3+pyje00cbdjnQsPHbPp1ES5jYn2xYX4LsJ432LWGj+3SAKWsHmqDsQDPsyJS9xUDZaZhO3h3
 c2R4AgZbZ8DvYEdsF3tZF9ASPW34UzU=
X-Proofpoint-ORIG-GUID: YnspGK9_kxCxd_lSdosaqaQUzeAeiKGJ
X-Proofpoint-GUID: yVoiYwNm7l3tTLJmi7WGH9OQ5XHfCMMu
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0fb611 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=LQ_zCrnyqzgykt3FnisA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX55zHrrsr34qQ
 8NItA6wf3zCzJKpaTVd4xI26daaMJV2M2JhTwQhzaPpzSkDXrPFlkDk8TGVoWJxpCaFFhV7hhKi
 7AKRYzyyYU1AMsXkWIImfSRoPFIwRJUt6+rHE/U++tDZi3lA4a8MimEV9VW2iGMhxv8n5POmIgf
 AsQZFuF+Y40DzC6mGr7LMv606fKjtPErog232MSxo748j9bx1pjS8uVe4fANWGW6ATNzAzuf/c4
 w9nDiOGicyQyDa60SH3HDb9RcHu/Ui9RVFQC1805hymem68qsAnHbyF1+Vl20HQhhl1WllP41kx
 5iiqkLhUxnTVdI+nIqduiUCTqZltjinCws7qQZAZsMj8wBBzdIvD+cz2BrOxRa402kc/QAxHMdN
 e+DLPpE+uk+ihHQhdgVn94CePSFJzBnIcJ3+JnYEUuE0ackV8+cgjxQEP7RdSe180l+LLWtRYfN
 H9D/T1wf3+J/5PXRR8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 30 Nov 2026, at 4:51=E2=80=AFAM, Namhyung Kim <namhyung@kernel.org> =
wrote:
>=20
> On Sat, Nov 28, 2026 at 12:42:52PM +0000, Bradley Morgan wrote:
>> On 7 September 2026 06:14:29 BST, Athira Rajeev =
<atrajeev@linux.ibm.com>
>> wrote:
>>> Power10 introduces prefixed instructions that are 8 bytes wide.  =
objdump
>>> emits these as two lines: the first carries both the raw bytes and =
the
>>> mnemonic, while the second carries only the raw bytes of the second =
word
>>> with no mnemonic:
>>>=20
>>> 1020900c:  0b 00 10 06  pla  r31,757280  # 102c1e2c =
<cctki_vi_ML_CCZ4>
>>> 10209010:  20 8e e0 3b
>>>=20
>>> disasm_line__parse_powerpc() calls disasm_line__parse() on the =
mnemonic
>>> portion of the line.  disasm_line__parse() returns -1 when the name
>>> string is empty, which causes disasm_line__new() to return NULL, =
which
>>> causes symbol__parse_objdump_line() to return -1, which immediately
>>> breaks the objdump output parsing loop in =
symbol__disassemble_objdump().
>>>=20
>>> The result is that annotation of any function containing a prefixed
>>> instruction stops at the continuation word and all subsequent
>>> instructions in the function are lost.
>>>=20
>>> Fix this by treating an empty mnemonic as a valid case in
>>> disasm_line__parse_powerpc(): skip the call to disasm_line__parse() =
and
>>> set the instruction name to an empty heap-allocated string instead,
>>> allowing parsing to continue to the next line.
>>>=20
>>> Reported-by: Narendra Nalli <narnalli@in.ibm.com>
>>> Reported-by: Vijay Puliyala <vpuliyal@in.ibm.com>
>>=20
>> yes, thanks
>>=20
>> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>>=20
>>=20
>> Tested-by: Bradley Morgan <bradley.morgan@linux.dev> # Power10
>=20
> Thanks!
>=20
> Athira, I assume we would send v2 with the new tags as well as fixes =
for
> issues found by Sashiko.

Yes Namhyung,
I will be sending a V2 addressing the issues found by Sashiko.

Thanks Bradley and Tejas for checking the patch.

Athira
>=20
> Thanks,
> Namhyung



