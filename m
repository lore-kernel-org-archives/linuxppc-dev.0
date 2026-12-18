Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04928606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q2TgLGxT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrNkX5Msvz3bWX;
	Fri, 18 Dec 2026 21:12:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797588756;
	cv=none; b=ocI3r8kEJpA1CO9mEPU4+8gazqMUAbynQQ5qk8TRciJzyYMG+kf6WayUWDt6+7qxYLIpO73BnA9D3WwMKorvalzaHxzDzB0SxgnTk6vUD4k3dCcSUww3K2JOyFyfgz63tw+pwFKJeBTfRcTP4vtPSKXnuv0ply2GOy+JWHsHVskWCnoPUpuhlRkGt3PNet3BDFDO6wBUTO7mQANjRDlSBUX+XHggKMRIKdnEpXmWzNJZEIz3Vo3094e6OavBrKKuuqzrQe39DAz+f9OJMBVX40Mr0CJMHetHibC6ofvVqao2b1Eb+nCh0eQsWIrbl/wXUDOWLw+EUzEcqwmaMAmYTA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797588756; c=relaxed/relaxed;
	bh=43REhB0blsvRD3a5OKVU81Akzm2Zkmyc1zMMhwcV920=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YloBicHz1L8G5caERpHHLOZIq0Vo83z5TojjY8rLqZ+ejAfffDBTkUeReaaZSJOuOYU3SoC5evXrL40swQtsOFkQkypMMKsC2IZxLa6GT7zglJfGFQUFfEUiTznBDVMfoGbWjUK5WicxHuCjUj26S3YYNh/EcykkuBl08AZ5iJENilGqIEcmtQW71ZoQnVJfMKa3R97TideRktWgScix2/D1VEYr1L3swcXJdFDWfWSvybaIMpgPGxGqRuFbV3xO0hFGal9ncqd7kq1FJkg7SnS97yy2fn9yMautHKohGjKNpEl426CICb0LLZSPciszl0VUnX7LgznSwbQpNzyzcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q2TgLGxT; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q2TgLGxT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrNkW6cwSz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 21:12:35 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7UG23677908;
	Fri, 18 Dec 2026 10:12:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=43REhB0blsvRD3a5OKVU8
	1Akzm2Zkmyc1zMMhwcV920=; b=q2TgLGxTUqJduY59dcJdM9+NXepXmfqTLD49V
	6Srj8EhUA/d8Qxhhv3JYdWjMRq8yOSEMtHbUemmhll82P2wYCxagItGXMmS4njmc
	kkOBLCB5sLROEajSrvMHx5VK3s0YBuybYRgxXmuuAQx7BcMKcYFjcvLtlls8K/cQ
	FgB62MVxdJOpppC6wkGzFeliKvcTv/D9+2SpS28xJQ/JLs2vcy8jqu7e0HjDVWGP
	W3bRQ74DNIu9i4L/HU9r40+k1oenL9QNDBJ/ygpYE7P+hFDL3mu0Jrqm6gS4ruCr
	rh2nMYixa1PEYKYbEKxM88S1hHHEY+ktUOIDIGWA6SFZtG3Fg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbyc83-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:23 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7YJCU1995984;
	Fri, 18 Dec 2026 10:12:23 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfhnbg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIACM8629164094
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 10:12:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15B4158064;
	Fri, 18 Dec 2026 10:12:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A19D858056;
	Fri, 18 Dec 2026 10:12:18 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with SMTP;
	Fri, 18 Dec 2026 10:12:18 +0000 (GMT)
Date: Fri, 18 Dec 2026 15:42:17 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
Message-ID: <ayUHAfaVA_AAXbcw@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261218054322.698886-2-srikar@linux.ibm.com>
 <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
 <0dc7518a-0003-406e-beff-19c2afed4145@linux.ibm.com>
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
In-Reply-To: <0dc7518a-0003-406e-beff-19c2afed4145@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: jeOyOqJDKAxJ-KROR2E90tcU64YSySKF
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b250708 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=LXlk0np40WxXmkrEyL8A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwDZfIR7Z7tSA
 XLYotYaT1IlsxQKhFzDDcGAqOobqKzWbzh5OZkiTprrGxsMtZT+LhamqgfR1JWUW1GWiJ7U73Sk
 ZjEH0AWnHQMQih6Fq+7NqF1xrrSy/iJd2u9eec7xiCj1K3wZzJOgG5JvwchnUl/gMeB+i4Mfg2P
 uLFMyZMFioynlnEgQsCl94fWGzaMx2U/eyJflXYt63hvYHdhiPTiUSex+rxFbWN+2NiGsmp4nHw
 elCR4Mn9O6grPeTfY6uTT6Gc3qGA+ZQJFFLDO7TLLWeNDV2ronlypRoH7lE1gQqZSoY3SsL7G0q
 s8k6Ru7gRZj20bgQl7FaRJHBcK4UYlSuE/b8yT9qKKM8Lllg+VFJDmNDoF+m17+s5hm4bPx7+oI
 ha2fVoEQ+6b6J5AP+MgZWFqmxTtRzvhuJQXzgzE5l79Z+Nd+25X+vevoS5bgIHugVooOjkeJ4L6
 seMb5nyaF3BizHl8x2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwpcE/rd9pi5Q
 vZsbFgKTzQegHpuv0Yn2xKxvRwu/1ap0IGSOWgChSxoUDnfg89aPy26RHU9krXyq4O57V5b+JNl
 /q0Dw4EgaTYU3gue9haXXhh/xLZfiBs=
X-Proofpoint-GUID: fUqe-vklAoCgHwc0JySKm7la1UrqYSxE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-18 12:48:45]:

> [Completely untested and not seen in detail]
> 
> ---
> 
> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> index 1ade9a811157..9be20789a483 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -202,6 +202,19 @@ static int find_cpu_id_range(unsigned int nthreads, int assigned_node,
>         return rc;
>  }
> +static unsigned int dlpar_first_cpu(const __be32 *intserv)
> +{
> +       unsigned int cpu;
> +       u32 thread = be32_to_cpu(intserv[0]);
> +
> +       for_each_present_cpu(cpu) {
> +               if (get_hard_smp_processor_id(cpu) == thread)
> +                       return cpu;
> +       }
> +
> +       return nr_cpu_ids;
> +}
> +
>  /*
>   * Update cpu_present_mask and paca(s) for a new cpu node.  The wrinkle
>   * here is that a cpu device node may represent multiple logical cpus
> @@ -293,10 +306,9 @@ static int pseries_add_processor(struct device_node *np)
>   */
>  static void pseries_remove_processor(struct device_node *np)
>  {
> -       unsigned int cpu;
> +       unsigned int cpu, first_cpu;
>         int len, nthreads, i;
>         const __be32 *intserv;
> -       u32 thread;
>         intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>         if (!intserv)
> @@ -305,21 +317,23 @@ static void pseries_remove_processor(struct device_node *np)
>         nthreads = len / sizeof(u32);
>         cpu_maps_update_begin();
> +
> +       first_cpu = dlpar_first_cpu(intserv);
> +       if (first_cpu == nr_cpu_ids) {
> +               pr_warn("Could not find cpu to remove with physical id 0x%x\n",
> +                       be32_to_cpu(intserv[0]));
> +               goto unlock;
> +       }
> +
>         for (i = 0; i < nthreads; i++) {
> -               thread = be32_to_cpu(intserv[i]);
> -               for_each_present_cpu(cpu) {
> -                       if (get_hard_smp_processor_id(cpu) != thread)
> -                               continue;
> -                       BUG_ON(cpu_online(cpu));
> -                       set_cpu_present(cpu, false);
> -                       set_hard_smp_processor_id(cpu, -1);
> -                       update_numa_cpu_lookup_table(cpu, -1);
> -                       break;
> -               }
> -               if (cpu >= nr_cpu_ids)
> -                       printk(KERN_WARNING "Could not find cpu to remove "
> -                              "with physical id 0x%x\n", thread);
> +               cpu = first_cpu + i;
> +               BUG_ON(cpu_online(cpu));
> +               set_cpu_present(cpu, false);
> +               set_hard_smp_processor_id(cpu, -1);
> +               update_numa_cpu_lookup_table(cpu, -1);
>         }
> +
> +unlock:
>         cpu_maps_update_done();
>  }


okay, the code gives clarity on what you were thinking.
Yes, this should work.

However efficiency wise, I think our both implementations look similar.

-- 
Thanks and Regards
Srikar Dronamraju

