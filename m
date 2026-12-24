Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53E1606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 09:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F9/X6ucW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw3M606JHz2yhY;
	Thu, 24 Dec 2026 20:23:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798104209;
	cv=none; b=Pe4CJQ0IEOokA+hEXyr/u7PDt5KE8N0jwne24bX9FsIo/fSBYlkjUcbMsyJfKxDJaEZU9bRARhrFVnH5oFJksdS4N6je2ctD0JnU5lixomQxMQVKrr8OKuKM5DorWJNqEBgVnmoiJD7ERfpFs8X+sGCCSz8bjloEU6k5NO7GDHdMKwM6SunB3ZRQDNH4I+Y90M75HysJ2burEmBbvORvBfTnufBj+loFC+oW6o22uXJZ8vOOAHg09eMRTbrblokgpfF6Bx7a2/fNUAKxBE9ICfJ8v6FHQ+BGe8QfvNpo2gg1Uz9q4Su12ko3SnZH5vHhdHbGa/MSp1wA9EvGERW8Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798104209; c=relaxed/relaxed;
	bh=0wfvTLvykabWnvANQoWPx519FhogbLMtyrhz+iRXpxA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=YWUPcBIpJVH01Npub9+IBE5owEORzs/9JxMATer8d3I6gx2b71IBRaA8J0AUjkSlmcQ2G+SLiF+Nvm18+3zXonoYH/FxlCfPGiOfzRTuiQ4NZNWLlJ+ugrTAu6bvY7ooBgQxPguQBf1YPIMtm1ICragANNvm7+ph2KzItgKavjbeqxz00CUm1MGOpYJuvoybHxP9jLAg5ge3TqdX+Q6nHpaaA89knM3tkgt2B5rle9QHK/XBndjCbXygZPnPPER/tbRoOwoZuRdNrwri3MTeCOmaM8FFBD9UNEabXSnet268xus4JKUHeMuX+gVDpXPwHok7iLwzTraU7fmG6qxA3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F9/X6ucW; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F9/X6ucW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw3M52R9Gz2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 20:23:28 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5USfG4032272;
	Thu, 24 Dec 2026 09:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0wfvTL
	vykabWnvANQoWPx519FhogbLMtyrhz+iRXpxA=; b=F9/X6ucWlFroYl2pOzlNGT
	ndOvFUa0sriJrN5Mik6rK4Uo1SG86rNpdt1D/zty9PX/VGf4rOBWe51RePBJyhpR
	+0VDwXBRShOm3wUcTwHL0X1FTBKWgF0bm9wNtoyq4QIRlUxDAPOYbf6EngFjw+X/
	i7UQNP2sVXDz3OuV9SWKw05UmnwMN53V4N0Iod/Xz02bnKUMpkrw3yO/1Xpuz2iz
	uDm4qpgKyi+TxyqRPCGFmoejZMPLqpZjn7UcgwvyyftzuGcFz00x1IcwT8Ch+SNU
	E613O5cZDiVRw42p9oe3ftedFwVVRkDNIywK2iYFyrXCe9UCgMg8vi86HTOWAfbg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmdwqr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 09:23:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94XXR3589975;
	Thu, 24 Dec 2026 09:23:08 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g65rs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 09:23:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO9N6sY38666578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 09:23:06 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2A8BD20043;
	Thu, 24 Dec 2026 09:23:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 741EA20040;
	Thu, 24 Dec 2026 09:23:04 +0000 (GMT)
Received: from [9.124.212.135] (unknown [9.124.212.135])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 09:23:04 +0000 (GMT)
Message-ID: <e618949d-e357-4b7e-a453-a2044ad6f6ba@linux.ibm.com>
Date: Thu, 24 Dec 2026 14:53:03 +0530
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
User-Agent: Mozilla Thunderbird
Subject: Re: Power Macintosh 9500 Regression.
To: Jann Goldberg <janntasticmug@gmail.com>
Cc: mpe@ellerman.id.au, Thorsten Blum <blum@kernel.org>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        linuxppc-dev@lists.ozlabs.org, Thorsten Blum <thorsten.blum@linux.dev>,
        Finn Thain <fthain@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
 <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org>
 <axV66teSWm4kywf_@kernel.org>
 <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org>
 <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
 <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
 <76858757-c4f0-41d8-b1f9-394726b79290@linux.ibm.com>
 <CAE4y3eK=96gy6ye6YsW=V6LyKdozZOf4iOQyObi9YB3fvigKtA@mail.gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAE4y3eK=96gy6ye6YsW=V6LyKdozZOf4iOQyObi9YB3fvigKtA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXwG4DBUkiQY62
 vmuMRawUFWBJUcNRzzKDU2/26uR1NanziCtsbBSrW1Y5XNdn3yRM8XqvGM2V1uKIb7iOUTzVqVm
 sxIJoiPu3nI/In0zfuOegCfjewGHNRqMWSJRRaDJMK9t64HnNCIrTfNPYbRrfcd4iH9O9moNqU+
 /MApDQb2PlYDtHpBaWkkNwXIQruao5iKwEusU41nw8BUYVW5INe8RO8lu13xjPCvTbU2w9wDGnc
 +MOO49chKwYYJUwyGlHbeZMVepjBSihHtijuTGdbc03vCn1bxGgWdsP8/ONx1wl7GiYKwTi+dZn
 0RycdD4ypf56BZaAlgQMGX7autLKGxrR4gGoOlF6CJy9sXmDMuzqMimsVGMJCiYaKtinNHvg/wL
 T3WnhoeurmyD2bOJI+wFS/dJ0ZSfIWJnd1O11r7j60/VtG+dCkmuRXktFgp67jNjbnqysBmKM14
 MxXcOtBwJp2kmFOd4IQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX4TZzjpiQkFTI
 3B9wEyO3ZuLrol5BfpPsiA5Y4E45rKuSYF3H+/Bg7P4T8QF01b8kdJpsJcckXQ8wEUOZJSzwg40
 8omG8v9lW8QuGVMSt2GX9oSxfkWd9tQ=
X-Proofpoint-GUID: iplFv1dLzGcWgNEQd3FbjMxQFEb8LKFl
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2ce47d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Wi8cZwOiK3HXfqhEVkQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: n5oGDtQY7UeEyuWptJA9JxfkY5GsPKVL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi jann,

Please avoid top posting. It makes the discussion difficult to follow

On 12/24/26 5:23 AM, Jann Goldberg wrote:
> I can send you my config. Removing the warn call did not fix the crash. It was when I deleted that section of code that it stopped crashing. Here is my config. 


Looking at your config file, you have

# CONFIG_SMP is not set
CONFIG_NR_CPUS=1
CONFIG_FORCE_NR_CPUS=y


>     If possible can you collect these on a working kernel?
> 
>     1. what is nthreads?   << could be derived from lscpu
>     3. The value of nr_cpu_ids.  << This is 1.
> 

nr_cpu_ids is fixed at 1 with this configuration.
Could you share the lscpu output from a working kernel?

>     I have few hypothesis. (None of them are proved)
>     1. Align is causing nr_cpus_ids to be more than NR_CPUS?
>     2. it is hitting pr_warn or WARN early in boot where calling printk is not safe?
> 
If you see that patch, you likely have (nthreads > 1). if nthreads == 1 then
it wouldn't call set_nr_cpu_ids.

In that case, CONFIG_NR_CPUS=<num_of_cores> * <nthreads> might help. But your objective
is to boot UP kernel, then it doesn't make sense.

I agree, with CONFIG_NR_CPUS=1, it is desired to boot the system in UP mode.

Maybe something like below? (Completely untested)

---

diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
index d218c8cc1f73..e98802d912f0 100644
--- a/arch/powerpc/kernel/prom.c
+++ b/arch/powerpc/kernel/prom.c
@@ -378,7 +378,10 @@ static int __init early_init_dt_scan_cpus(unsigned long node,
         if (IS_ENABLED(CONFIG_PPC64))
                 boot_cpu_hwid = be32_to_cpu(intserv[found_thread]);
  
-       if (nr_cpu_ids % nthreads != 0) {
+       /* Only adjust nr_cpu_ids when the new value is permitted. */
+       if (!IS_ENABLED(CONFIG_FORCE_NR_CPUS) &&
+           nr_cpu_ids % nthreads != 0 &&
+           ALIGN(nr_cpu_ids, nthreads) <= NR_CPUS) {
                 set_nr_cpu_ids(ALIGN(nr_cpu_ids, nthreads));
                 pr_warn("nr_cpu_ids was not a multiple of threads_per_core, adjusted to %d\n",
                         nr_cpu_ids);



