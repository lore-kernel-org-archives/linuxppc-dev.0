Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC04606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tgaTpfuN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0n60nznz3bp7;
	Tue, 15 Dec 2026 00:06:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253594;
	cv=none; b=UNIFxRcEnsMFhcgv/ZH/3ArylEAGVBE+2Z+ccj2M8zsWmxj7rTmbu0rtxuOyOEVJt4r/mApRjMwdE/fgxEdCItn+6OSIpR9T/kVcmDfAzD3qAeW9z6ZvzxFbiDrXQqC4uFaKRqrHjLPKCRca8zah7SZqQ0q+FXQO2A6s0fcdxGMfnDetIT7TPq6ZRzmhw+R3kchKm7k42q8WJ6rhFO9Pbt1WOEEU9aThQRNbBzbr4h6FaOb503petJDc+iiyIaBF2HusLH5GEzEPwSgrzZG8GYbIzI0YuBZv4ApHwyg+mYajn4qNMvlXoiQgEBMPW6Helr+wuulvbGXPC/pC7E6rmg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253594; c=relaxed/relaxed;
	bh=WYOtTeiV7T8ZHcCBIl+et89mI19gjf830ZYIxaZWfR0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=FJ659PhurMKTYaqw5sn036sdQ+TP5j1D/G8RH70QxdQhL8qlj1PNDXoAGbd0k7oAWpo7sMGYxR7wzqE3rEd5h6eNAy4Yk8THjv0aK8uSvOq8CVSis0aPnHj1liM0IkLfnZppYTKcPbTEv/7LDDs/WhYW6iLvGcF2K5uyZ/PA5Sc5mwOO1ERRdFBgmFzSx/fbDCEMQfspPtDUlV7DpwapE52NZ577UA8fq7scNeTREmBI38RWeKnYx4vC+ZLlr0n1VQjIQgiK8NKelxd3NGXJ0cvno+us2JqvxZDGIJ4TYEsL7HaXM/jAa5BzmvyGhh78TTWU+TsVK/R/6AQ/Mv9adQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tgaTpfuN; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tgaTpfuN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0n50jxkz3bnr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:06:32 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBULPn233385;
	Mon, 14 Dec 2026 13:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WYOtTe
	iV7T8ZHcCBIl+et89mI19gjf830ZYIxaZWfR0=; b=tgaTpfuNs3DOOkG3VmVBTz
	d8ky84gqrqVkRS4pVtbdQkau/DSJO3qEd4BiF+8vZoReK7xIcA/7Dzy1yg508HMP
	nBT3Jmy289zfmKAPRnRHaU43X6YnHlN2qrhu6Uj/ACLsHri/d4BU/MKxi+0d19rl
	ZYp71+517hDeEPk8Un4mhxpob2udr2X6/VKz5qp7/jowZo5fmMzOfT+MAQUq50JI
	agrsQJTEwI/Y7NI/dx7bGra1gNfLwzkeUlgFDOcF4ifXtJKthKwLAO3TcdgST99x
	YMmTLkkH37LGkykV8Xf+hUMaznXiExPjib6yxr909xGfz9Io/yZf2+cZKVInvm8A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfgumy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJM8m696989;
	Mon, 14 Dec 2026 13:05:55 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpn3vc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5spc45351244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:54 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1814358062;
	Mon, 14 Dec 2026 13:05:54 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B06D58052;
	Mon, 14 Dec 2026 13:05:48 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:47 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        Shivang Upadhyay <shivangu@linux.ibm.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com,
        sourabhjain@linux.ibm.com, rppt@kernel.org, ruanjinjie@huawei.com,
        baoquan.he@linux.dev, Anushree Mathur <anushree.mathur@linux.ibm.com>
Subject: Re: [PATCH] powerpc/crash: update fdt on cpu hotplug remove
Date: Mon, 14 Dec 2026 18:35:46 +0530
Message-ID: <179725330892.40760.987428856241922966.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103085319.51480-1-shivangu@linux.ibm.com>
References: <20261103085319.51480-1-shivangu@linux.ibm.com>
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: nz45ILdRMH57Z7HAwmOWwAO1LUNgdPsa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0Oz85lWuSiyH
 duOv7nmmSj1yoDndJWf3Ykr/4AQt5upmyI42zeS6ElYhyhXHbMxKiUksDJXLjUlnsNvXw72yGTe
 FL0LxrB1QeKgqjQORJBrEDB27dwnuvc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX8zE+of6aWvld
 3vRFNTXg9dE46VPKIwsyFNq6bb8ZINNfxOIEaL+M1lXtEkT6MmR0eYSu341G1W9YoT6SOPIBloW
 oZAvac8z6siiV8I6anm9NTCNzFk+6Gxyfrv/Xhm6khZPy7FmQnjZFD5PYAPCOP3JdaPE7U8gHxy
 2yC/qzry3XXDZm7LIP7YqCW4qGgVnhHgdChYcZhVLZ4FQWTMiWGw/iHfj38zEo6AifFG2baq2tY
 Cqb7hqJu9GApsUKTWJ/aQ1WmRJ9bTZt0tfVaoM32ysg6F96V8+MyPje/KvFK/dE30nXHpvvyX0Z
 l29z0Gqs7UYIk1ow+wspCYiYII9mRMjB69O7mLFpqc566wdWIrewjcL7DMS8xcKtttJqwmbizXM
 E7xQlduLvQD8LYjkRDYUrOcqnqMIFozx0le89nUOvJdqNgkmXCQq5+i0YlPBECl/RZNf0YRkEZy
 2CF7Io1FnNhV3KZ+sFQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fe9b5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=XWsQ8LyhaV2X9p3tXNsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: _7S83AYjBRi_5XVfCx17R3G1hyMNKZe-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 03 Nov 2026 14:23:19 +0530, Shivang Upadhyay wrote:
> Currently fdt for crash kernel is not updated on cpu hotplug remove,
> which can lead to the following XIVE warnings on the crash kernel
> bringup.
> 
> [    0.630795][    T1] xive: H_INT_GET_QUEUE_INFO cpu=16 prio=6 failed -55
> [    0.630912][    T1] xive: Error -55 getting queue info CPU 16 prio 6
> [    0.680899][    T1] xive: H_INT_GET_QUEUE_INFO cpu=17 prio=6 failed -55
> [    0.681000][    T1] xive: Error -55 getting queue info CPU 17 prio 6
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/crash: update fdt on cpu hotplug remove
      https://git.kernel.org/powerpc/c/a56b942018d9f9d95b272edd288aec1e4c37186b

cheers

