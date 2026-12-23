Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F52606A68F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FBE/lOoB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvWCd135Xz3bmM;
	Wed, 23 Dec 2026 23:15:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798028109;
	cv=none; b=fE7cBnNfrpJS64VecCsxUWXM29h74hXt/tY1d3BLy37g0ZrBgNI3blwuBqXF+XqUJ21rbThe4flWAaLuAF+C/fycGJNJ3nhcdpJtNV66GWcG2umMa629jr8TaAZwCOUB+5DlWIc/6MGS4dRD/s7A9FZaa1faOJ0ynXwaeHumLd/3eoVxEvs/q09H3EUchky7bsFSyrSjHcZixeZxYMNEGYcRLzb9mX6Z4/KWPEpxnrqDLsct8uvzCJc0iI1dKX2Ud+fHLyGNw7kEBV5uqqQT8DKh9+Mqy1I2LGnFPfdH4O2O9iOVstFLWNsKFM5uvYrFoOfBumoP9Z5BjV1Y46en9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798028109; c=relaxed/relaxed;
	bh=vBhPavdOuh4OEajQgUCm11Ns+O0z6iD+aKFbB91Cftc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YoXhBfSMd2NqwoN/6TXCutjQq4PWGm2DxgdshiJjIEK4SpsBjLe9GCp/OaDADxflou5Eq3SlwdWUHxjcRQF4qVA6UBN1NtOABPpZuHJS/wNg/L3xezGSH64IcMLKPRRlVKfhGXYxgriHm1jNlnmI9YV57A+VgXCeWqQixNlLE4g6HUVW053CX3aDYSYlbxl00+88e07ieG7ffs+/wW1poeOjn/DLocDAWEub4ww1PFv16D3viy2DalFlI60f+rAZYF0K6gr6fGsd2SqRtHEeVnoIA9ZMZJ5eElqH+6n+ILlnGWsGVThdrfJAkfoFFCWbG8FVHAGO0uN9NknlrKlwdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FBE/lOoB; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FBE/lOoB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvWCc2n8rz3bfG
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:15:08 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC4nHY3541923;
	Wed, 23 Dec 2026 12:14:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=vBhPavdOuh4OEajQgUCm1
	1Ns+O0z6iD+aKFbB91Cftc=; b=FBE/lOoB9jz10+1jtNuLuCmYmQNyeMkrGRwCU
	MIX4MHQ7fIl12PE/tfdInx4uEQv9wjnRndJwsWhcsKrRaY/IDuA96eo1d1rVcMa0
	4zrNg4NYTl3pVAg5Fg8Ub7A2butnt+sVN3FRt67mHOIVsoo8kvxSqygWHZcPOgp1
	VwBpVyL86/daecQIZ4x1BUJLduVRQo5DS6Xzf0C4c7ZvltcuiV+pDQgyX6mWEtsn
	zl7GK3oORwKMCQNXZta2irII/nGw1jL6Fy/Z7TVefypkB3f5N8s5y4NGYLvox9Fw
	99Y3pqzgqBtnOjz+VitWKlWFr57QlLISsGpCGp8MXFdvzRf/A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uey4gb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:14:57 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC5U4h3767896;
	Wed, 23 Dec 2026 12:14:57 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19kqug-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:14:57 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNCEuai23593634
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 12:14:56 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15C0D58063;
	Wed, 23 Dec 2026 12:14:56 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A8FD558055;
	Wed, 23 Dec 2026 12:14:52 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 12:14:52 +0000 (GMT)
Date: Wed, 23 Dec 2026 17:44:51 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 11/11] powerpc/eeh: Remove unused eeh_addr_cache_print
Message-ID: <ayu7Ow8hrkhti8Mt@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-12-sshegde@linux.ibm.com>
 <aytM0ZOTg9ARlS39@linux.ibm.com>
 <809857ef-5784-40e1-9b8b-2ec514d82729@linux.ibm.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <809857ef-5784-40e1-9b8b-2ec514d82729@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX/aAl3+WJ2u8I
 wmmJM2P4gIuqQPhfXji2V5wVffwaBvoq+etpPM+/79uHa/rPslKv1L5gAQAEzpElpGSHanEjOiY
 V0/MIaUNjC8AzoJ9K94FgOg+UuSBJXBwKzCt4hPnrMd6UNwmQ67+2T1hBl/5MBxQ+XUHw4jswkK
 ihcIR7/btuOCaukfR8BNe4tfMzTBHMYiAUoxd25yLBNEmZBOQxJnmbOIwanP4G6Uv+a429T3IWR
 OeoL4Xr9kNAyGX035yGi5E1lIv7FMkpFyki6WXdnQHkUQH4ljmU5YNswswpwCzjOF//dGoOV+Z7
 4m5b4PG6XNHRIzwnl0VkHDDnWM0KsLsrYiyryoVI2pKbmwE61mCSKMTyzk9qXBdSI9HJ9B1aV/4
 3BqJpIDE/VbZEgm4hWWLXYF5I7gWF6bUEOc3qGZCBlbwY5i2czLOAKPViF/jOs8f3c8Mxh0y90R
 kVE0+M4l8sp3sHWDemQ==
X-Proofpoint-ORIG-GUID: -IkhbPesO9uprWwmf74Eja8F_jla69lv
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2bbb42 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=mNWlGD5M1x-rTHTi0_4A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX+aq2kfSqtBF5
 Q2hFV3kTliEdiE7CIGJ5O1DZInikGHx3IasZUkRkXT1yjWhbM75ChQ5UIFXKoKhXy2mnk/3q5MX
 ndsyMOUEfcvWKX4li195A8ETRuZvL1U=
X-Proofpoint-GUID: r6OekY7gWCDc_t_H-mlAXthqhM6_MhhJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230045
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-23 10:25:32]:

> 
> 
> On 12/23/26 9:53 AM, Srikar Dronamraju wrote:
> > * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:26]:
> > 
> > > eeh_addr_cache_print() is a debugging helper that prints the
> > > contents of the EEH address cache.
> > > 
> > > eeh_addr_cache_show exists to print based on the debugfs eeh_addr_cache.
> > > One can write the similar code if really needed for debugging.
> > 
> > Since its anyway in #ifdef DEBUG, which is not enabled, may be it was left
> > around as a quick helper for debugging whenever required.
> > 
> > While keeping it around, may help to reuse it quickly, it may have broken
> > code too since it never gets compiled.
> > 
> if anyone needs to print it, they can refer to eeh_addr_cache_show and write their
> own API.

Yes, thats understandable

Reviewed-by: Srikar Dronamraju <srikar@linux.ibm.com>

-- 
Thanks and Regards
Srikar Dronamraju

