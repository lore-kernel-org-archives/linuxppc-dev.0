Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE47606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E2bqmXaq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqnwv22mpz3bjG;
	Thu, 17 Dec 2026 22:04:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797505471;
	cv=none; b=YmOJLCjcg7OMsH4B41Xkvjg9aAYXDNMNnIyGzH06X/VI6/4cjUHG+888Vr8GYZq82JlyuEU9xeuZJALU3tYKo++OsrLPJeRRsVuyd45vP4VSNmwWC9EhiESxjL3OK8X4LdwV8YPg+hX8br/+jDA9fkFktOZ4wHFgHigH/TTTOu8YvMtL6DPLZ8Sqv39DQtDriwNQwl3wONtQOcvRJ1/auN120Oz41I2FfGb6chgYgpDNJryTO9c0Y2gRRhB1wdb9E16jb7LR9eAqsgfEmtxaN2+m1Gb+JvjM7viUTev343FeALjvJmnaV12o164kczXyOxZfXJb2vRpm/JW65SuL7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797505471; c=relaxed/relaxed;
	bh=UJfZ/MxY8GbtYiLfjlrmOhpx8U0y23cYf+DUiXtktaM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=BIwX3OuxSHnW+CwlWLBoGigueU+tFG8LhRslYReuHhC5VruoNTSrhpNkZVz5RHCzJBHpjeABT8zxRZzkRWcNR5kqh3pnQeiyu2cA8EXt7pr8gRXGFotBT+j5e2bNU+GVeWBa9M2KuAj2KMJ/lV4A+LV1PUmI895wqC9uc8dA4QhtX2ktxBneP1EOvlzRP65OJLgt3VsEC6GnH4L6qjLYUY1uNzB9i9K6WAMj9tBTDTf90+7R4n3pVgmdVjCei3V6x++C9epoRf7IXGYeAHdh7pAB40nEmjS3Zwi9XmBEkO6u3W2fr/4iDRKBL/MWcy/Kn9ereoN5sIqcDmw1jZkqTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E2bqmXaq; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E2bqmXaq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqnwt0vBfz3bdq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 22:04:29 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH80HHh1916153;
	Thu, 17 Dec 2026 11:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UJfZ/M
	xY8GbtYiLfjlrmOhpx8U0y23cYf+DUiXtktaM=; b=E2bqmXaqGVI5zPavbOlbCQ
	j3D9e9a9/juRkHasFTQT1jnjBSi0SsWYaQCNJT+oNrV3yzVeNN+MXD5BW204GsYI
	SNMalH6avIbbQE7MP/cHKE2WZ/BFdWz516ZjLObd5SAW6hJ1vEYz5sK4Z5ve1Lf5
	bNSj2fLs5FVwbejMldOOGJM0NAmEHjR2VJn6gUSCXc65tZQQ0yMYfx2Er19dotFx
	UbOXI5zSOf0+2Zz1tSSy/fe7Hd8ep0SRxOx6WNIvlRVafuRlQOxVvsPhiW6SxbQZ
	v73m5j4k5XZu/BMrwHrvl2cgkjovoHaQjYxrMPKbB+1is1P0nmds9igh8leir1bg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbsyrm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:04:06 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7nMLT425879;
	Thu, 17 Dec 2026 11:04:05 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfd7r1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:04:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHB44Rt24445468
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 11:04:04 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6DB715814B;
	Thu, 17 Dec 2026 11:04:04 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D61C5812D;
	Thu, 17 Dec 2026 11:03:56 +0000 (GMT)
Received: from [9.43.115.131] (unknown [9.43.115.131])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 11:03:55 +0000 (GMT)
Message-ID: <2f347c46-1a89-4113-a6e6-90eb99b47c08@linux.ibm.com>
Date: Thu, 17 Dec 2026 16:33:54 +0530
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
Subject: Re: [PATCH v7 2/4] powerpc/pseries/eeh: Implement RTAS-based EEH
 error injection
To: Narayana Murty N <nnmlinux@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        "Oliver O'Halloran" <oohall@gmail.com>,
        Timothy Pearson <tpearson@raptorengineering.com>,
        Alex Williamson <alex@shazbot.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin
 <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org, sbhat@linux.ibm.com,
        harshpb@linux.ibm.com
References: <20261123102237.95860-6-nnmlinux@linux.ibm.com>
 <20261123102237.95860-8-nnmlinux@linux.ibm.com>
 <d9a9c743-ed90-442f-9ce2-a91d901fa081@linux.ibm.com>
 <3d1493e0-6586-44f9-81b0-d1a800df90ee@linux.ibm.com>
 <0a4309a9-2ab4-4706-83d5-159821f694b4@linux.ibm.com>
Content-Language: en-US
From: Sourabh Jain <sourabhjain@linux.ibm.com>
In-Reply-To: <0a4309a9-2ab4-4706-83d5-159821f694b4@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 4fqkLg7TjHfdB6R1UYnhv-pctFsnZ5IV
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b23c1a6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=u3Uki8chcCSNtZ90vzwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX1h0ME/CdlZT3
 Tc9jeLjXjWKqDZ1RAWsNennFtTFF4mkQfUqXcN2MuKWmlJUCOQgS0eVkmbL8rRXrAtbt5LsVFpK
 e6qGQwhR5sSun/35I++NivKI78GTpJddykloQa6o/nhwzDzxTsP2gyOUEv8LXHidknRgcvHHIA4
 5lDNNz9/2GXpeHQmnkRgZXVC2zS/Or22Ih4ROoAlF5laUy0p8El/9vktmt1dwqk31f9yHRuxzsy
 NzdwkgRE7gOq8++AcsaQeZEV9l8KCa3oQHGRUw13jFp5b57Lu6HvaJF2Ll5KOoU109nTqTwHAc9
 nNAsi7BaOc+5HxsEPohiynHX3IMRpvT9HYYH3apGUYUG/IqlD94Nj4ktgTYNraOaJnRh7bUnBqL
 exwCoScFZHqOz/fMPWNMa+0+qFwl/sCVIMM3GExgHO95SCN07bM6troWpTkmSi21QIqVRXlsn3B
 Dp/ikBukFaFfyrgKRpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX5oTmwHD7FT7e
 3Zi24xo+LTG4yXSc3gopbCKCdnGtauq3OVVcUC++V+gE9XcGiFQGSwz5xobD8BhGf9SjlDPecu8
 2crFKxVxv1q6Nq3nSDA0RKEPfgfVLZ8=
X-Proofpoint-GUID: wOlCF5V3INgx9wahm81aycydnpJ-rrhY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170043
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/12/26 12:18, Narayana Murty N wrote:
> Hi Sourabh,
>
> Thanks for the review.
>
> On 16/12/26 10:42 AM, Sourabh Jain wrote:
>> Hello Narayana,
>>
>> On 15/12/26 20:19, Sourabh Jain wrote:
>>>
>>>
>>> On 23/11/26 15:52, Narayana Murty N wrote:
>>>> pseries_eeh_err_inject() only emulates MMIO errors in software and
>>>> ignores the address and mask.  Use the PAPR RTAS services
>>>> ibm,open-errinjct, ibm,errinjct and ibm,close-errinjct instead, so the
>>>> platform raises the error for a given IOA bus address.
>>>>
>>>> EEH_ERR_TYPE_32 and EEH_ERR_TYPE_64 select the ioa-bus-error and
>>>> ioa-bus-error-64 classes and the matching parameter buffer layout.  
>>>> The
>>>> class token is read from the "ibm,errinjct-tokens" property of 
>>>> /rtas; if
>>>> the class is not advertised the request fails with -EOPNOTSUPP. The
>>>> buffer comes from the RTAS work area allocator, and the session is 
>>>> closed
>>>> on every exit path after a successful open.  A mutex serializes 
>>>> sessions
>>>> started through this backend.  Statuses specific to these services, 
>>>> such
>>>> as "already open", are mapped to errno locally; rtas_error_rc() is
>>>> unchanged.
>>>>
>>>> For memory and I/O load/store functions the address must be a PCI bus
>>>> address within an assigned standard BAR (BAR0-BAR5) of the matching 
>>>> type,
>>>> memory or I/O, of a device in the PE. pci_lock_rescan_remove() 
>>>> protects
>>>> the PE device list walk and snapshots the PE address and BUID before
>>>> releasing the lock and opening the RTAS session. Config-space and DMA
>>>> functions, and requests with address and mask both zero, are not 
>>>> checked.
>>>> The mask is passed to firmware unchanged.
>>>>
>>>> Remove eeh_pe_inject_mmio_error().  eeh_break_device() is now used 
>>>> only by
>>>> debugfs, so build it only with CONFIG_DEBUG_FS.
>>> [...]
>>>> Firmware without the ERRINJCT services or class token no longer 
>>>> gets the
>>>> software-emulated injection; the request fails with -ENODEV or
>>>> -EOPNOTSUPP.
>>>>
>>>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>>>> ---
>>>>   arch/powerpc/include/asm/eeh.h               |  26 +-
>>>>   arch/powerpc/kernel/eeh.c                    |  10 +-
>>>>   arch/powerpc/platforms/pseries/eeh_pseries.c | 334 
>>>> +++++++++++++++++--
>>>>   3 files changed, 338 insertions(+), 32 deletions(-)
>>>>
>>>> diff --git a/arch/powerpc/include/asm/eeh.h b/arch/powerpc/include/ 
>>>> asm/eeh.h
>>>> index b7ebb4ac2c71..f7743dcf75a4 100644
>>>> --- a/arch/powerpc/include/asm/eeh.h
>>>> +++ b/arch/powerpc/include/asm/eeh.h
>>>> @@ -9,6 +9,7 @@
>>>>   #ifdef __KERNEL__
>>>>     #include <linux/init.h>
>>>> +#include <linux/ioport.h>
>>>>   #include <linux/list.h>
>>>>   #include <linux/string.h>
>>>>   #include <linux/time.h>
>>>> @@ -310,7 +311,30 @@ int eeh_pe_reset(struct eeh_pe *pe, int 
>>>> option, bool include_passed);
>>>>   int eeh_pe_configure(struct eeh_pe *pe);
>>>>   int eeh_pe_inject_err(struct eeh_pe *pe, int type, int func,
>>>>                 unsigned long addr, unsigned long mask);
>>>> -int eeh_pe_inject_mmio_error(struct pci_dev *pdev);
>>>> +
>>>> +/*
>>>> + * Return the resource type (IORESOURCE_MEM or IORESOURCE_IO) of 
>>>> the BAR that
>>>> + * error function @func addresses, or 0 if it does not take a BAR 
>>>> address.
>>>> + * Config-space functions take a config register offset and DMA 
>>>> functions
>>>> + * take a DMA address.
>>>> + */
>>>> +static inline unsigned long eeh_err_func_to_res_type(int func)
>>>> +{
>>>> +    switch (func) {
>>>> +    case EEH_ERR_FUNC_LD_MEM_ADDR:
>>>> +    case EEH_ERR_FUNC_LD_MEM_DATA:
>>>> +    case EEH_ERR_FUNC_ST_MEM_ADDR:
>>>> +    case EEH_ERR_FUNC_ST_MEM_DATA:
>>>> +        return IORESOURCE_MEM;
>>>> +    case EEH_ERR_FUNC_LD_IO_ADDR:
>>>> +    case EEH_ERR_FUNC_LD_IO_DATA:
>>>> +    case EEH_ERR_FUNC_ST_IO_ADDR:
>>>> +    case EEH_ERR_FUNC_ST_IO_DATA:
>>>> +        return IORESOURCE_IO;
>>>> +    default:
>>>> +        return 0;
>>>> +    }
>>>> +}
>>> [...]
>>>>     /**
>>>>    * EEH_POSSIBLE_ERROR() -- test for possible MMIO failure.
>>>> diff --git a/arch/powerpc/kernel/eeh.c b/arch/powerpc/kernel/eeh.c
>>>> index 2d7898ef6b8c..d4c018849787 100644
>>>> --- a/arch/powerpc/kernel/eeh.c
>>>> +++ b/arch/powerpc/kernel/eeh.c
>>>> @@ -1571,6 +1571,8 @@ static int proc_eeh_show(struct seq_file *m, 
>>>> void *v)
>>>>   }
>>>>   #endif /* CONFIG_PROC_FS */
>>>>   +#ifdef CONFIG_DEBUG_FS
>>>> +
>>>>   static int eeh_break_device(struct pci_dev *pdev)
>>>>   {
>>>>       struct resource *bar = NULL;
>>>> @@ -1664,14 +1666,6 @@ static int eeh_break_device(struct pci_dev 
>>>> *pdev)
>>>>       return 0;
>>>>   }
>>>>   -int eeh_pe_inject_mmio_error(struct pci_dev *pdev)
>>>> -{
>>>> -    return eeh_break_device(pdev);
>>>> -}
>>>> -
>>>> -#ifdef CONFIG_DEBUG_FS
>>>> -
>>>> -
>>>>   static struct pci_dev *eeh_debug_lookup_pdev(struct file *filp,
>>>>                            const char __user *user_buf,
>>>>                            size_t count, loff_t *ppos)
>>>> diff --git a/arch/powerpc/platforms/pseries/eeh_pseries.c b/arch/ 
>>>> powerpc/platforms/pseries/eeh_pseries.c
>>>> index b12ef382fec7..c8466017d1e4 100644
>>>> --- a/arch/powerpc/platforms/pseries/eeh_pseries.c
>>>> +++ b/arch/powerpc/platforms/pseries/eeh_pseries.c
>>>> @@ -17,13 +17,17 @@
>>>>   #include <linux/export.h>
>>>>   #include <linux/init.h>
>>>>   #include <linux/list.h>
>>>> +#include <linux/mutex.h>
>>>>   #include <linux/of.h>
>>>>   #include <linux/pci.h>
>>>>   #include <linux/proc_fs.h>
>>>>   #include <linux/rbtree.h>
>>>>   #include <linux/sched.h>
>>>>   #include <linux/seq_file.h>
>>>> +#include <linux/sizes.h>
>>>>   #include <linux/spinlock.h>
>>> [...]
>>>> +#include <linux/string.h>
>>>> +#include <linux/unaligned.h>
>>>>   #include <linux/crash_dump.h>
>>>>     #include <asm/eeh.h>
>>>> @@ -32,6 +36,7 @@
>>>>   #include <asm/machdep.h>
>>>>   #include <asm/ppc-pci.h>
>>>>   #include <asm/rtas.h>
>>>> +#include <asm/rtas-work-area.h>
>>>>     /* RTAS tokens */
>>>>   static int ibm_set_eeh_option;
>>>> @@ -786,41 +791,324 @@ static int pseries_notify_resume(struct 
>>>> eeh_dev *edev)
>>>>   }
>>>>   #endif
>>>>   +/* Size of the ibm,errinjct work buffer */
>>>> +#define RTAS_ERRINJCT_BUF_SIZE            SZ_1K
>>>> +
>>>> +/*
>>>> + * Look up the ibm,errinjct class token for a generic EEH error 
>>>> type in the
>>>> + * "ibm,errinjct-tokens" property of the /rtas node.  The property 
>>>> is a
>>>> + * packed list of (NUL-terminated class name, big-endian 32-bit 
>>>> token)
>>>> + * entries, so tokens are not necessarily aligned.
>>>> + *
>>>> + * rtas.dev holds a reference on the /rtas node for the life of 
>>>> the system,
>>>> + * so none is taken here.
>>>> + *
>>>> + * Return: 0 and *@token set on success, -EINVAL for an 
>>>> unsupported @type,
>>>> + * -EOPNOTSUPP if fixrmware does not advertise the class, -EIO if the
>>>> + * property is malformed.
>>>> + */
>>>> +static int pseries_eeh_get_errinjct_token(int type, u32 *token)
>>>
>>> Should we use rtas_token() instead?
>>
>> Is there a specific reason for reading the token from the device tree 
>> instead of
>> using rtas_function_token()?
>>
> Yes. The token being looked up here is an error injection class
> token, not an RTAS function token.
>
> The "ioa-bus-error" and "ioa-bus-error-64" class tokens are
> advertised as packed name/token pairs in the "ibm,errinjct-tokens"
> property of the /rtas node, rather than as individual RTAS
> function properties.
>
> Neither rtas_token() nor rtas_function_token() provides a lookup
> for these class tokens.
>
> The function tokens for ibm,open-errinjct, ibm,errinjct and
> ibm,close-errinjct are already obtained using
> rtas_function_token() in pseries_eeh_err_inject().
>
> Hence, the separate helper is needed for the class-token lookup.
>>>
>>>> +{
>>>> +    const char *name, *p;
>>>> +    size_t namelen, remaining;
>>>> +    int len;
>>>> +
>>>> +    switch (type) {
>>>> +    case EEH_ERR_TYPE_32:
>>>> +        name = "ioa-bus-error";
>>>> +        break;
>>>> +    case EEH_ERR_TYPE_64:
>>>> +        name = "ioa-bus-error-64";
>>>> +        break;
>>>> +    default:
>>>> +        return -EINVAL;
>>>> +    }
>>>> +
>>>> +    p = of_get_property(rtas.dev, "ibm,errinjct-tokens", &len);
>>>> +    if (!p)
>>>> +        return -EOPNOTSUPP;
>>>> +
>>>> +    for (remaining = len; remaining; ) {
>>>> +        namelen = strnlen(p, remaining);
>>>> +
>>>> +        /* Need the NUL terminator and a whole token after it. */
>>>> +        if (namelen == remaining ||
>>>> +            remaining - namelen - 1 < sizeof(u32)) {
>>>> +            pr_warn_once("EEH: malformed ibm,errinjct-tokens\n");
>>>> +            return -EIO;
>>>> +        }
>>>> +
>>>> +        if (!strcmp(p, name)) {
>>>> +            *token = get_unaligned_be32(p + namelen + 1);
>>>> +            return 0;
>>>> +        }
>>>> +
>>>> +        namelen += 1 + sizeof(u32);
>>>> +        p += namelen;
>>>> +        remaining -= namelen;
>>>> +    }
>>>> +
>>>> +    return -EOPNOTSUPP;
>>>> +}
>>> [...]
>>>> +
>>>> +/*
>>>> + * Return true if @addr, a PCI bus address, lies within an 
>>>> assigned, enabled
>>>> + * standard BAR (BAR0-BAR5) of @pdev whose resource type is 
>>>> @res_type.
>>>> + * Expansion ROM, SR-IOV resources and bridge windows are not 
>>>> supported.
>>>> + *
>>>> + * On pseries, unassigned BARs are zero-based and flagged 
>>>> IORESOURCE_UNSET,
>>>> + * so they would otherwise translate to a bus range starting at zero.
>>>> + */
>>>> +static bool addr_in_pdev_bars(struct pci_dev *pdev, unsigned long 
>>>> res_type,
>>>> +                  unsigned long addr)
>>>> +{
>>>> +    struct pci_bus_region region;
>>>> +    struct resource *res;
>>>> +    resource_size_t len;
>>>> +    int bar;
>>>> +
>>>> +    for (bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
>>>> +        res = &pdev->resource[bar];
>>>> +
>>>> +        if (resource_type(res) != res_type)
>>>> +            continue;
>>>> +
>>>> +        if (res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED))
>>>> +            continue;
>>>> +
>>>> +        len = pci_resource_len(pdev, bar);
>>>> +        if (!len)
>>>> +            continue;
>>>
>>>
>>> IIRC you mentioned pcibios_resource_to_bus() is not needed in v6 and 
>>> region.start and region.end is good enough. So I would recommend the 
>>> below check to be something like:
>>> if (in_range(addr, region.start, resource_size(region)))
>>>     return true;
>>>
>
>>>
>>> - Sourabh Jain
>>>
>>>> +
>>>> +        pcibios_resource_to_bus(pdev->bus, &region, res);
>>>> +        if (addr >= region.start && addr - region.start < len)
>>>> +            return true;
>>>> +    }
>>>> +
>>>> +    return false;
>>>> +}
>>>> +
>>>> +/*
>>>> + * Check that @addr, a PCI bus address, lies within a standard BAR 
>>>> of type
>>>> + * @res_type of a device in @pe. Must be called with 
>>>> pci_lock_rescan_remove()
>>>> + * held to protect PE device list traversal and PCI resource 
>>>> consistency.
>>>> + */
>>>> +static int validate_addr_in_pe(struct eeh_pe *pe, unsigned long 
>>>> res_type,
>>>> +                   unsigned long addr)
>>>> +{
>>>> +    struct eeh_dev *edev, *tmp;
>>>> +    struct pci_dev *pdev;
>>>> +
>>>> +    eeh_pe_for_each_dev(pe, edev, tmp) {
>>>> +        pdev = eeh_dev_to_pci_dev(edev);
>>>> +        if (pdev && addr_in_pdev_bars(pdev, res_type, addr))
>>>> +            return 0;
>>>> +    }
>>>> +
>>>> +    pr_debug("EEH: addr 0x%lx is not within any matching BAR of 
>>>> the PE\n",
>>>> +         addr);
>>>> +    return -EINVAL;
>>>> +}
>>>> +
>>>> +/*
>>>> + * Fill the ibm,errinjct work buffer.  The layout depends on the 
>>>> generic EEH
>>>> + * error type, not on the firmware class token.  @addr is a PCI 
>>>> bus address
>>>> + * and @mask is passed to firmware unchanged.  Word layouts are 
>>>> defined by
>>>> + * PAPR for ioa-bus-error and ioa-bus-error-64.
>>>> + */
>>>> +static void prepare_errinjct_buffer(void *buf, u32 pe_addr, u64 
>>>> buid, int type,
>>>> +                    int func, unsigned long addr,
>>>> +                    unsigned long mask)
>>>> +{
>>>> +    __be64 *buf64 = buf;
>>>> +    __be32 *buf32 = buf;
>>>> +
>>>> +    memset(buf, 0, RTAS_ERRINJCT_BUF_SIZE);
>>>> +
>>>> +    switch (type) {
>>>> +    case EEH_ERR_TYPE_32:
>>>> +        buf32[0] = cpu_to_be32((u32)addr);
>>>> +        buf32[1] = cpu_to_be32((u32)mask);
>>>> +        buf32[2] = cpu_to_be32(pe_addr);
>>>> +        buf32[3] = cpu_to_be32(BUID_HI(buid));
>>>> +        buf32[4] = cpu_to_be32(BUID_LO(buid));
>>>> +        buf32[5] = cpu_to_be32(func);
>>>> +        break;
>>>> +    case EEH_ERR_TYPE_64:
>>>> +        buf64[0] = cpu_to_be64(addr);
>>>> +        buf64[1] = cpu_to_be64(mask);
>>>> +        buf32[4] = cpu_to_be32(pe_addr);
>>>> +        buf32[5] = cpu_to_be32(BUID_HI(buid));
>>>> +        buf32[6] = cpu_to_be32(BUID_LO(buid));
>>>> +        buf32[7] = cpu_to_be32(func);
>>>> +        break;
>>>> +    }
>>>> +
>>>> +    pr_debug("EEH: errinjct buffer: type=%d func=%d addr=0x%lx 
>>>> mask=0x%lx\n",
>>>> +         type, func, addr, mask);
>>>> +}
>>>> +
>>>> +/*
>>>> + * PAPR allows only one open ERRINJCT session: while one is open,
>>>> + * ibm,open-errinjct returns -4 ("already open") to any other 
>>>> caller.  Hold
>>>> + * this mutex across open/inject/close so concurrent requests 
>>>> through this
>>>> + * backend run one after another instead of failing.  It does not 
>>>> exclude
>>>> + * direct sys_rtas() users of the same facility, who still get the 
>>>> firmware
>>>> + * status.
>>>> + */
>>>> +static DEFINE_MUTEX(errinjct_mutex);
>>>> +
>>>> +/*
>>>> + * Map an ibm,{open,errinjct,close}-errinjct status to an errno. 
>>>> rtas_error_rc()
>>>> + * does not know the statuses specific to these services, so the 
>>>> mapping is
>>>> + * local.  A -1 may be a firmware hardware error or a kernel 
>>>> lockdown denial,
>>>> + * which rtas_call() does not distinguish, so it is reported as -EIO.
>>>> + */
>>>> +static int pseries_errinjct_errno(const char *op, int rc, bool 
>>>> is_open)
>>>> +{
>>>> +    pr_debug("EEH: %s failed: status=%d\n", op, rc);
>>>> +
>>>> +    switch (rc) {
>>>> +    case RTAS_HARDWARE_ERROR:
>>>> +        return -EIO;
>>>> +    case RTAS_INVALID_PARAMETER:
>>>> +        return -EINVAL;
>>>> +    case -4:
>>>> +        /* open: already open; others: not the opener, or not open */
>>>> +        return is_open ? -EBUSY : -EIO;
>>>> +    case -5:
>>>> +        /* open: PCI error injection is not available */
>>>> +        if (is_open)
>>>> +            return -EOPNOTSUPP;
>>>> +        fallthrough;
>>>> +    default:
>>>> +        pr_warn_ratelimited("EEH: %s failed: unexpected status %d\n",
>>>> +                    op, rc);
>>>> +        return -ERANGE;
>>>> +    }
>>>> +}
>>>> +
>>>>   /**
>>>>    * pseries_eeh_err_inject - Inject specified error to the 
>>>> indicated PE
>>>>    * @pe: the indicated PE
>>>> - * @type: error type
>>>> - * @func: specific error type
>>>> - * @addr: address
>>>> - * @mask: address mask
>>>> - * The routine is called to inject specified error, which is
>>>> - * determined by @type and @func, to the indicated PE
>>>> + * @type: generic EEH error type (EEH_ERR_TYPE_32 or EEH_ERR_TYPE_64)
>>>> + * @func: error function (EEH_ERR_FUNC_*)
>>>> + * @addr: address; its meaning depends on @func
>>>> + * @mask: address mask, passed to firmware unchanged
>>>> + *
>>>> + * Inject the error using the RTAS ibm,open-errinjct, ibm,errinjct 
>>>> and
>>>> + * ibm,close-errinjct sequence, with the ibm,errinjct class token 
>>>> taken from
>>>> + * the "ibm,errinjct-tokens" property.
>>>> + *
>>>> + * For memory and I/O load/store functions @addr is a PCI bus 
>>>> address within
>>>> + * a standard BAR (BAR0-BAR5) of the matching resource type 
>>>> (memory or I/O)
>>>> + * of a device in the PE; otherwise -EINVAL is returned. Expansion 
>>>> ROM,
>>>> + * SR-IOV resources and bridge windows are not supported. This 
>>>> includes @addr
>>>> + * of zero with a non-zero @mask. Config-space and DMA functions 
>>>> pass @addr
>>>> + * through unchanged. A request with @addr and @mask both zero 
>>>> carries no
>>>> + * address and is passed through. EEH_ERR_TYPE_32 uses 32-bit 
>>>> address and
>>>> + * mask words and EEH_ERR_TYPE_64 uses 64-bit ones.
>>>> + *
>>>> + * pci_lock_rescan_remove() is held while validating device BARs and
>>>> + * snapshotting PE configuration parameters, but is released before
>>>> + * acquiring errinjct_mutex and entering RTAS to avoid holding the 
>>>> global
>>>> + * rescan/remove lock across firmware latency.
>>>> + *
>>>> + * Return: 0 on success, negative errno on failure.
>>>>    */
>>>>   static int pseries_eeh_err_inject(struct eeh_pe *pe, int type, 
>>>> int func,
>>>>                     unsigned long addr, unsigned long mask)
>>>>   {
>>>> -    struct    eeh_dev    *pdev;
>>>> +    int open_token, errinjct_token, close_token;
>>>> +    struct rtas_work_area *area;
>>>> +    unsigned long res_type;
>>>> +    int session_token;
>>>> +    u32 class_token;
>>>> +    u32 pe_addr;
>>>> +    u64 buid;
>>>> +    int close_rc;
>>>> +    int rc;
>>>>   -    /* Check on PCI error type */
>>>> -    if (type != EEH_ERR_TYPE_32 && type != EEH_ERR_TYPE_64)
>>>> +    if (!pe || !pe->phb)
>>>>           return -EINVAL; 
>> [...]
>>>>   -    switch (func) {
>>>> -    case EEH_ERR_FUNC_LD_MEM_ADDR:
>>>> -    case EEH_ERR_FUNC_LD_MEM_DATA:
>>>> -    case EEH_ERR_FUNC_ST_MEM_ADDR:
>>>> -    case EEH_ERR_FUNC_ST_MEM_DATA:
>>>> -        /* injects a MMIO error for all pdev's belonging to PE */
>>>> -        pci_lock_rescan_remove();
>>>> -        list_for_each_entry(pdev, &pe->edevs, entry)
>>>> -            eeh_pe_inject_mmio_error(pdev->pdev);
>>>> -        pci_unlock_rescan_remove();
>>>> -        break;
>>>> -    default:
>>>> -        return -ERANGE;
>>>> +    if (func < EEH_ERR_FUNC_MIN || func > EEH_ERR_FUNC_MAX)
>>>> +        return -EINVAL;
>>>> +
>>>> +    rc = pseries_eeh_get_errinjct_token(type, &class_token);
>>>> +    if (rc)
>>>> +        return rc;
>>>> +
>>>> +    /* The 32-bit buffer format carries 32-bit address and mask 
>>>> words. */
>>>> +    if (type == EEH_ERR_TYPE_32 &&
>>>> +        (upper_32_bits(addr) || upper_32_bits(mask)))
>>>> +        return -EINVAL;
>>>> +
>>>> +    res_type = eeh_err_func_to_res_type(func);
>>>> +
>>>> +    pci_lock_rescan_remove();
>>>> +    if (res_type && (addr || mask)) {
>>>> +        rc = validate_addr_in_pe(pe, res_type, addr);
>>>> +        if (rc) {
>>>> +            pci_unlock_rescan_remove();
>>>> +            return rc;
>>>> +        }
>>>>       }
>>>>   -    return 0;
>>>> +    pe_addr = pe->addr;
>>>> +    buid = pe->phb->buid;
>>>> +    pci_unlock_rescan_remove();
>>>> +
>>>> +    open_token = rtas_function_token(RTAS_FN_IBM_OPEN_ERRINJCT);
>>>> +    errinjct_token = rtas_function_token(RTAS_FN_IBM_ERRINJCT);
>>>> +    close_token = rtas_function_token(RTAS_FN_IBM_CLOSE_ERRINJCT);
>>>> +
>>>> +    if (open_token == RTAS_UNKNOWN_SERVICE ||
>>>> +        errinjct_token == RTAS_UNKNOWN_SERVICE ||
>>>> +        close_token == RTAS_UNKNOWN_SERVICE)
>>>> +        return -ENODEV;
>>>> +
>>>> +    mutex_lock(&errinjct_mutex);
>>
>> Instead of defining a new lock for errinjct, could we use the
>> rtas_function lock mechanism? Pointing the .lock of open-errinjct,
>> errinjct and close-errinjct at one shared mutex would serialize them.
>>
>> Using the rtas_function lock keeps serialization in one place (the 
>> table),
>> so sys_rtas and in-kernel callers share the same lock automatically, 
>> with
>> no separate lock. It also protects an in-kernel errinject sequence from
>> interleaving with sys_rtas calls from userspace.
>>
>> Refer to the commit below for more details on per-RTAS-function locking:
>> adf7a019e5f8 ("powerpc/rtas: Facilitate high-level call sequences")
>>
> As discussed in v6 [2][3], the intention of errinjct_mutex is to
> serialize the complete open/inject/close sequence, since PAPR
> allows only one ERRINJCT session to be open at a time.
>
> Using the existing per-RTAS-function locking mechanism makes
> sense here. We can use a shared mutex for all three RTAS
> functions and explicitly hold it across the complete sequence
> in pseries_eeh_err_inject().

Yes a common lock for all three RTAS service.

>
> This would also prevent individual sys_rtas() calls from
> interleaving with an active in-kernel error injection sequence.

Yes, that's one of the main intentions.


>
> One thing to note is that sys_rtas() acquires and releases the
> function mutex for each individual call. Therefore, a userspace
> ERRINJCT session opened before the kernel acquires the mutex
> can still cause the kernel's ibm,open-errinjct call to return -4.

This is expected.

- Sourabh Jain

>
> So the existing -4 handling in pseries_errinjct_errno() is
> still required, as discussed in [3].
>
> I'll adopt the shared RTAS mutex in v8, retaining the existing
> session scope and firmware error handling.
>
> [2] 
> https://lore.kernel.org/all/55a6ca4a-d58e-4203-a806-c6eac3849aeb@linux.ibm.com/
>
> [3] 
> https://lore.kernel.org/all/7a841990-f4f5-44f9-b49b-30183a85368d@linux.ibm.com/
>
> Thanks,
> Narayana Murty.
>
>> - Sourabh Jain
>>
>>>> +
>>>> +    do {
>>>> +        rc = rtas_call(open_token, 0, 2, &session_token);
>>>> +    } while (rtas_busy_delay(rc));
>>>> +
>>>> +    if (rc) {
>>>> +        rc = pseries_errinjct_errno("ibm,open-errinjct", rc, true);
>>>> +        goto out_unlock;
>>>> +    }
>>>> +
>>>> +    /* ibm,errinjct takes the physical address of a 1KB work 
>>>> buffer. */
>>>> +    area = rtas_work_area_alloc(RTAS_ERRINJCT_BUF_SIZE);
>>>> +    prepare_errinjct_buffer(rtas_work_area_raw_buf(area), pe_addr, 
>>>> buid,
>>>> +                type, func, addr, mask);
>>>> +
>>>> +    do {
>>>> +        rc = rtas_call(errinjct_token, 3, 1, NULL, class_token,
>>>> +                   session_token, rtas_work_area_phys(area));
>>>> +    } while (rtas_busy_delay(rc));
>>>> +
>>>> +    if (rc)
>>>> +        rc = pseries_errinjct_errno("ibm,errinjct", rc, false);
>>>> +
>>>> +    rtas_work_area_free(area);
>>>> +
>>>> +    /* Always close the session; keep the injection status if it 
>>>> failed. */
>>>> +    do {
>>>> +        close_rc = rtas_call(close_token, 1, 1, NULL, session_token);
>>>> +    } while (rtas_busy_delay(close_rc));
>>>> +
>>>> +    if (close_rc) {
>>>> +        close_rc = pseries_errinjct_errno("ibm,close-errinjct",
>>>> +                          close_rc, false);
>>>> +        if (!rc)
>>>> +            rc = close_rc;
>>>> +    }
>>>> +
>>>> +out_unlock:
>>>> +    mutex_unlock(&errinjct_mutex);
>>>> +    return rc;
>>>>   }
>>>>     static struct eeh_ops pseries_eeh_ops = {
>>>
>>
>


