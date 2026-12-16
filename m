Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8BC606A33B
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kXSJ9M2T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzdT0tV6z3cPS;
	Wed, 16 Dec 2026 14:18:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391101;
	cv=none; b=lyASsa20aluxJVjpEgqknFtVlaZGqfPE8j3Rupxe1SVp7MltcH/FMX7qTi9002SJJwkc1cXAsz1BW1Korl3hJhSFrw2hGKK0b+YArwX9Eo8uL7QoPZcENK2TC4/lbzllEjvnmMZUy7y/QqiH6D/lm3o6rlcl84Z8H505gLcOVzu8Zh83L7uPyl7Cu1MzA01wbe8ArJduXsEODRSpd2aLYfrRTo4k2nufO7GDcl1aa2fUguqL9YUIAeeTn+F3+n3cwNr56shcWvd5BBhVC0zSGMKGAeRaXlj7phVu/xiByJqstjUeosWJfrtIG2u3KV+CE0S8adikU5QoBYG6ud7U7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391101; c=relaxed/relaxed;
	bh=as32tpEWrlXy/I7VTjT2zTS9YhFz0en3Euw/7WXY8tE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=iS1xxSUsKlihZceggYVz/hfdx74AKw40U7OzveCXRchbUnqoR7cGSShSBBH8SZiguhpQPe1W1O14n/uWXinB6bjBLVbYWz+6meX+nrTA0ZU2G76UMO9uBO3+3JNyPpkuJAiPOs5hmq+Qgc/vtEHYIMY+dnb5sZRpMGZ5oT31fgJMOoxrBaZmtKEhESbHFazz8Dl5NsavnnwblvUDg7x8MALvsuuWkDRpzNn3rTlDmREPGiN1+YYkzy+/JnI4M3fXpODTorc/rZ4ib+Xn46llUNkBmGeyhl1mGe0JkeWb1uklYFXoeNd+ZqM9Prz21gLyU+8XdWF8Vg84xh3FNipFdQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kXSJ9M2T; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kXSJ9M2T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzdS28nQz3cJr
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 14:18:19 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20cMX2335866;
	Wed, 16 Dec 2026 03:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=as32tp
	EWrlXy/I7VTjT2zTS9YhFz0en3Euw/7WXY8tE=; b=kXSJ9M2Tf+ahrFCh7r2Hdm
	FQgVJcisnSoDYPSZrEPayi8GHkpyENOIAwwhogn1VW3ddfDDNjxBUId5zzHD/Qdi
	Qc1SPZNPcxXbNNXsJDKkQXdEuRaFRMF4pDWcVtoLmPlyVyX4Yh+4YDsLvCO7J5u2
	F0/pFwhbiw18/78KuZnlvkMC3KC+IOl60y2f6bAKmc/QeimhnbgncivbdvuQ1Hn7
	1x587Vd9wUy43dxH5zG8/XtZnNqXwfmCFUDO5SKGfH/nAXWRnH2Qn2IKcmzd1HTG
	yoyXq5yZo52AYGt1/oSXtbfNpbIso8jSVV7FxPSqplUK93Rcj3C1uBjYx6KuWwTQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbkav0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nHJH3265784;
	Wed, 16 Dec 2026 03:18:00 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptbkq0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG3HxMs33948380
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 03:17:59 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EAA5B5805A;
	Wed, 16 Dec 2026 03:17:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8DB658056;
	Wed, 16 Dec 2026 03:17:50 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.48.174])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 03:17:50 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        Frank.Li@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        kuba@kernel.org, pabeni@redhat.com, Eric Dumazet <edumazet@kernel.org>,
        Julian Braha <julianbraha@gmail.com>
Cc: kernel-janitors@vger.kernel.org, linusw@kernel.org, kees@kernel.org,
        colin.i.king@gmail.com, rosenp@gmail.com, joao@joaoff.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        dmaengine@vger.kernel.org
Subject: Re: [PATCH v3] powerpc: remove dead 440SP code
Date: Wed, 16 Dec 2026 08:47:48 +0530
Message-ID: <179739038670.235156.13141073096851907474.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260901152341.1219343-1-julianbraha@gmail.com>
References: <20260901152341.1219343-1-julianbraha@gmail.com>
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
X-Proofpoint-ORIG-GUID: BgpcTRIYINRacxdV_HwsA2JyQZEW9PzT
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2202e9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=EtFXi7UknMbE2cXFzUIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfX6CK2w/I1e5Fq
 plZil78lgoXDOkicPSP8DWtZRUjleRMcedyCzMPfPCl7ej7HeoRRKxJ8RRY9HBMz4gOw3afSqLi
 CHqh0AhNiBSqfD6u6+ZK/RHyO9za2QQQ1y2qVsxwU61t+2K3nIfdor1hy2GyEr4VthYo//XRN8X
 9vLGXXQNy1lKAwP3ofLVHHq38c84xwUIiDxlHycsOmJX9a6xDmcfoQta5/jOlT8cTmhPYU8L9Jw
 ezE0Ra21bT1BxOAKfqKTMu45MRzXNLBPqAAiUsK+DukHWFw19H31X7AbGnWLTmEVrSkFsP0VjG3
 896o3e8XqdyRbnFyaMCvqaOPLdB2aEXk3sokApyTde9E0EdWhE6nZBm/MCMpzBt48+iPZ+EVFhn
 UIep90jH47yBMLSUGR9BbSUd+GR0DuEWqf7efbsnttRqg1L+s6lkVfGUzr49UytyfZEWPqez0PO
 kHy4x67qW+IInl7YaXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXyYMvIt8LRe07
 xBUf8eRyzaf654rOkytVCFW1z+JqkBDpjUEVtTb9+NcYqFz3MYD69rXWth2Z5osZvzd7xnkMSa6
 knxL9aCtm1IbRdWnnjhcg5gisSQWo04=
X-Proofpoint-GUID: Y7wq13u78dVKmevgOvTUAKxFxG0bZftZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160011
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Sep 2026 16:23:41 +0100, Julian Braha wrote:
> The 440SP config option can never be enabled, making all references to it
> dead code.
> 
> The only board using CONFIG_440SP was IBM LUAN, which was commented out by
> commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
> arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
> commented out Kconfig entries").
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc: remove dead 440SP code
      https://git.kernel.org/powerpc/c/a7c161e1b165b281726b5d016b70318a8d478fba

cheers

