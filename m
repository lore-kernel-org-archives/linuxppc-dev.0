Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB10D606A68E
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 02:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FspFh0Rs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfzM33d5cz3bkd;
	Thu, 03 Dec 2026 13:38:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796265487;
	cv=none; b=PVVPENZ6KUEM7wxNAWrGPybVVELKBfaNXTM5fU1i2MrNf3bhW0VgnA4wK7jKt3ZdT4TjYG2Zu0ey46Lodg8Yva04s4qDiDBAFTvBQqgDtygtXcustyhwv9J5ge4zr0IseHvx9/sv1ystVUhchdXTIccwYm23gE4xo8l4rtH6NGg8M5VBpJO3nI32K4YEQLKY9hGNwPlxcEXqhd4BSG0kgMCAl+vwWOR6eCE97bgzKPSWxFMZufNFtpDJ3mbs49KuVdfR6hjNTSR4SdnrG+9l1rq33yO9GikycRtahakEjNo5gZQmpWiqrHoqCW82I4vdAJwnExlSwvaA+etXiEcfJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796265487; c=relaxed/relaxed;
	bh=k3K/6sd/nY4DW5SYZJAR6Woynf4be4aWchD1KczCh3s=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=DRMtGFH2qgBuYVx1lTFnR8z3TM2K/NFrE4BGKAREqgEsYPwJcmowACKnWhpsE8cWAcJECGm8Vtd6rbOestQBbqPyGL16d+LlBygwgwVTWa/wjhnMtMEm2fTDpgqph8ZtEXxVNgPAU1SZmrTvzqoqE2SzLAHqqsDdMmqQPXIAtc8uHmK1eMTPVSHdq7HCmUe5Wco2+fdSs80MSNMQ5z8ANsnewDzk1ivO4Pt2aih7W7jN+0bmpj8URycZ4SIWyHk0GaQKeO7Vszqt4wXWkrvsNN2UUJrD+RHViQ5qRuXkIln1KHTnjk7FHA9PJS5RGo9XpPvN9Kgt5/VF3Ykl7my2IA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FspFh0Rs; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FspFh0Rs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfzM21jNwz3bhG
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 13:38:05 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305miA639863;
	Thu, 3 Dec 2026 02:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=k3K/6sd/nY4DW5SYZJAR6
	Woynf4be4aWchD1KczCh3s=; b=FspFh0Rs2uwx3rr25mqN9BdCBMJnBj6CpQmgh
	q6KkjPOLRfqLU7Hys1LEejryEO5wbo5XTSXrn+g+Gy7sMjYkeWZdx482qfJ7LGx1
	Zg6LquDxiRgEg5ll17Kznua1Nm7p2vZMVlADNePt000059O4lrlEB2VSQ/jF5206
	67Ihzkez8WRKabEqiySLwbOCZY2aw5m6ALhwnl8czgp6Vdafl5G0oyRj/iRONcsA
	/dQdN6FtuwmjF9Ru9F2ytWzfNWIoWzqGuHRHPuz24sCgOZxdd+EEHiHa7QnP2yYP
	8FlzR8ububApEIYiYf0FS7YcfSWcprXDDBYLSe1vaiOzH/k5Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchw1wa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 02:37:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305CbR798706;
	Thu, 3 Dec 2026 02:37:57 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv62cs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 02:37:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B32buVK30737060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 02:37:56 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 985375805C;
	Thu,  3 Dec 2026 02:37:56 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 632CA58051;
	Thu,  3 Dec 2026 02:37:54 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with SMTP;
	Thu,  3 Dec 2026 02:37:54 +0000 (GMT)
Date: Thu, 3 Dec 2026 08:07:52 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Brian Johannesmeyer <bjohannesmeyer@gmail.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Revert "scripts/faddr2line: Combine three readelf calls
 into one"
Message-ID: <axDWAK_eMPtmWMXF@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20260905012449.3872882-2-srikar@linux.ibm.com>
 <aqhDm60zSZIazrnC@jpoimboe>
 <aqiqScJg8Ey5QnKl@linux.ibm.com>
 <axCo-rpJOROhVCWl@jpoimboe>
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
In-Reply-To: <axCo-rpJOROhVCWl@jpoimboe>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfX1HA+oDcYaDgX
 yMdGcRTgluHEZH6V9qKwqgoMBYmciVh8WsVmrHmnclKu+Ig/j6uRaXky07VJg+wb46ZVwp0WJ+R
 fAaRvSTLWy+93xifFvMpu1ZM8sMBAGV07bEvPf3FiJQQ76Sih+3RgGtLL2iZOsLsc+wdKMLrIIv
 PbFOHFgG1+f3cu0cztOtm+N4LCmwTUXP3VK5dr737fB532jqz67XaURetFJt4ApdFU6zs99Qh3N
 k3LhO8U/vhUF5OIVl5rrFNtjg7/cbksY7JpnjM4KQ/Ovl697D6XlJUYf20RPBxwokFtW2A0Zhlb
 90C0qQjkEy0SMqz59W+FB4GtPYXqaTwgDt8FxomBpKLXPtCyhMEzcoZjPLrCKAxLkwDbQDsBs7n
 iVHkNL2Eh+wucEhyOu7o02gK5m+DuZW37nt+io7wuJ9Lk75Ikhezn8b4uHVy5z9Mh6wqBsYBe2d
 alzPRBxDLS7jYD6n0Lw==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b10d606 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=kowf6Qjib-YOUsRnH0UA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: xt90Zkm1E8pNysKlXf9o40oSBLgBskuT
X-Proofpoint-GUID: p2rKhdCmcx1XfyVpLt2C0vtOlv-xxWgh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfXwPWXl7c+OrqF
 KEIcIk4EAi3mt79M6pVeKLqSHYoftjn1SWgodPU74DS1VjrPNmGJ75vxaItme6VygUFgn/XMHNX
 kkbeXBONMQsBvitNPuWQZxW35mX/bYY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030010
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Josh Poimboeuf <jpoimboe@kernel.org> [2026-12-02 15:27:26]:

> On Tue, Sep 15, 2026 at 07:45:37AM +0530, Srikar Dronamraju wrote:
> > 
> > diff --git a/scripts/faddr2line b/scripts/faddr2line
> > index 622875396bcf..6e867b053ac4 100755
> > --- a/scripts/faddr2line
> > +++ b/scripts/faddr2line
> > @@ -119,9 +119,9 @@ run_readelf() {
> >  	# This assumes that readelf first prints the file header, then the section headers, then the symbols.
> >  	# Note: It seems that GNU readelf does not prefix section headers with the "There are X section headers"
> >  	# line when multiple options are given, so let's also match with the "Section Headers:" line.
> > -	ELF_FILEHEADER=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/q;p' "$tmpfile")
> > -	ELF_SECHEADERS=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/,$p' "$tmpfile" | sed -n '/Symbol table .* contains [0-9]* entries:/q;p')
> > -	ELF_SYMS=$(sed -n '/Symbol table .* contains [0-9]* entries:/,$p' "$tmpfile")
> > +	ELF_FILEHEADER=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/q;p' "$tmpfile" || true)
> > +	ELF_SECHEADERS=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/,$p' "$tmpfile" | sed -n '/Symbol table .* contains [0-9]* entries:/q;p' || true)
> > +	ELF_SYMS=$(sed -n '/Symbol table .* contains [0-9]* entries:/,$p' "$tmpfile" || true)
> >  
> >  	rm -f -- "$tmpfile"
> >  }
> > 
> > Note: only the SECHEADERS line needs true but adding true to just that line looks hacky.
> 
> Hm, do you have SHELLOPTS=pipefail set in your environment?
> 

No,

$ echo $SHELLOPTS
braceexpand:emacs:hashall:histexpand:history:interactive-comments:monitor
$ set -o | grep -e fail -e pipe
pipefail        off
$ shopt | grep -e fail -e pipe
execfail        off
failglob        off
lastpipe        off
$ uname -m
ppc64le

And I face this problem with scripts/faddr2line only on ppc64le and not on x86 systems.

-- 
Thanks and Regards
Srikar Dronamraju

