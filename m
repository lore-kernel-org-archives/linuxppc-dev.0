Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF66606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 10:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XtID6wN5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqnqV1YV6z3bcP;
	Thu, 17 Dec 2026 21:59:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797505190;
	cv=none; b=iqLWTFRkeYzURUri+b/RZFZH/kba5XtH3SJdV5GH7Sn0/D8bYsH8uotdZ2wwIx+uj/0PkRce6hCYY8bPSJMnBv+/XrRuVd2lmZSNQweMTNPKbu25d8pHQdelY8MQdfCiDEkRpvCVJ9ZW3X4bL9cjayzqVxUFILVQuqQahlne7X+5B4w/0NZokLZajK+HZr/JqH23NfHE5UAFnnOGXzs/vfKdQ20lBTJ8QNhMs6akVO8t2e40xPNqe1ZQQTyz91svU2+jo48oDPGsVVYU1L/rRxLGrsH24MBQJxbY7OpXAbCwLIpKIf42zYdW2WarGd2PxqGmBoiBh9L23rryjwBhzg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797505190; c=relaxed/relaxed;
	bh=9NFUXeriuNIT/QQaoxF1v2ju1KglLq7ohlaCQSiS0hA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ce+PGwSzeisOEIwoTXqyyAd4E1ofWpz8MA8sySKyA4smMjEGGy+/4XzrREaI5p83/EzASMxYbHs6+BxyiLABvSyLB6nPAOZCH6TEa4pcN/gb2eujRdg20vZLJ4GL4huS4dq5+yNQrMqkX98jI29CtsHCZZOU+//tpFjg8loZPYlwftoro+Bg2fOqqzmyGVtBi+72dEyQSwh3O4cNccgROlw8KuOYINXTIscXPIz0esGfhxMHGrILb1qavn6OBF1RegJCOq+KuMYVtNx/1z0hYfrA/e/QmPtt6CRuuk7JAq88RdKVWSdPX8tqrEuXqPtS2VkbfU9cHlK678eH86FNyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XtID6wN5; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XtID6wN5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqnqT1m9zz3bZs
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 21:59:48 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH80AHu263002;
	Thu, 17 Dec 2026 10:59:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=9NFUXe
	riuNIT/QQaoxF1v2ju1KglLq7ohlaCQSiS0hA=; b=XtID6wN5FjBxeCT9zkxdmJ
	Lm/YJfQ5ALG0EbRXwDUkSDVth2bs3+DhvTBLqNIdU4YjNLpPGrLMcd4dqMZtm4f6
	Oq730nPzYOn5TsQNU+SRusDwvz3uU7FAwvl0LTOIFvge+ebX83uUhXg+mCFR5H4w
	IKoQbKLk60loX3ysroUHZQNzzxVS+4BQ2hAljboD06OoTF5fHCmPNvryMZFMyefY
	pg6wN3xdhNOMz8rYGsfqFQe5BuncjO7s0v/95onpsTaFUwqXTcwYSCDdhIFFfmn2
	endGIt6j+Y4BhtA1uX2gdqAdV7r4R0d3lKX5XyNQM0puXC6N3LMTAPJkPonKyVuA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemtp06-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 10:59:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7nIiB1156667;
	Thu, 17 Dec 2026 10:59:31 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk7260tug-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 10:59:31 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHAxUGm26411604
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 10:59:30 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CFD25805A;
	Thu, 17 Dec 2026 10:59:30 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B7F0358060;
	Thu, 17 Dec 2026 10:59:22 +0000 (GMT)
Received: from [9.43.115.131] (unknown [9.43.115.131])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 10:59:21 +0000 (GMT)
Message-ID: <47b59b85-42ca-4b24-af68-c5b92a727b9c@linux.ibm.com>
Date: Thu, 17 Dec 2026 16:29:20 +0530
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
 <50f0cda3-931f-4c41-a536-2fb415f31168@linux.ibm.com>
Content-Language: en-US
From: Sourabh Jain <sourabhjain@linux.ibm.com>
In-Reply-To: <50f0cda3-931f-4c41-a536-2fb415f31168@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXydyaZOSlvJDn
 vs+s04y4zkuykBX2p6+n4kyO6XrDLK6gk3+lAvBxOWTjKtfSA7E3SAkhBWt/2adAZjlPouG7ecG
 ynIOZrL8BXhAmZ6EVNReU4IB9i4SE78=
X-Proofpoint-GUID: aQUzygG7buTAaiN5N7ayI2c1Am-6jm_a
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b23c094 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ap03a53fgogvodLwno4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: eUT9ElnrBEaEbQeToUE_brTSz8zvGVLC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX5OtotFpdFfjh
 1aVbFetrmzKdJJvPccrOyOzdourz7GPnTUn5wyNkfWmnbILnw+UpXqG0yIxpKMrnTRnP2qWJHKl
 lGSftghDtanQMdj3CBS30U4pruGFgWaKXC1PdiRxSFVitYMXMjt/+ycSyQaTme2Vjs5mk24WC1T
 1KGjIIHkMMVAT2IHnWlirP9Jmv2PkWNC45LkpyHBlCL0N6NguW6LSGvx5dNwX6ABM8TkodinMcE
 o5Ltk88c3QC8tZB8cu+xXxZL9LF7g5zhPBHw5lpE2esY0WrKiP0Iq2trnI7r2DzpMf26cP9I+Dv
 ejRJRx8v+eReia3MRso26tLGklwMAvjZ4EkYeArg0hxRBTCxAdjWfLYTjFBTMaSaiEIYWBRnlQA
 HO9Ibpha+I4D0Ca/659YBX8EEdKkXXth5sUtjNz+/SNTyuDVqb9zSW9bEX7jQ8VxBc1cfIiaTLb
 TR5hR/jQaXTqz8GMFGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/12/26 12:02, Narayana Murty N wrote:
> Hi Sourabh,
>
> Thanks for the review.
>
> On 15/12/26 8:19 PM, Sourabh Jain wrote:
>>
>>
>> On 23/11/26 15:52, Narayana Murty N wrote:
>>> pseries_eeh_err_inject() only emulates MMIO errors in software and
>>> ignores the address and mask.  Use the PAPR RTAS services
>>> ibm,open-errinjct, ibm,errinjct and ibm,close-errinjct instead, so the
>>> platform raises the error for a given IOA bus address.
>>>
>>> EEH_ERR_TYPE_32 and EEH_ERR_TYPE_64 select the ioa-bus-error and
>>> ioa-bus-error-64 classes and the matching parameter buffer layout.  The
>>> class token is read from the "ibm,errinjct-tokens" property of 
>>> /rtas; if
>>> the class is not advertised the request fails with -EOPNOTSUPP.  The
>>> buffer comes from the RTAS work area allocator, and the session is 
>>> closed
>>> on every exit path after a successful open.  A mutex serializes 
>>> sessions
>>> started through this backend.  Statuses specific to these services, 
>>> such
>>> as "already open", are mapped to errno locally; rtas_error_rc() is
>>> unchanged.
>>>
>>> For memory and I/O load/store functions the address must be a PCI bus
>>> address within an assigned standard BAR (BAR0-BAR5) of the matching 
>>> type,
>>> memory or I/O, of a device in the PE. pci_lock_rescan_remove() protects
>>> the PE device list walk and snapshots the PE address and BUID before
>>> releasing the lock and opening the RTAS session.  Config-space and DMA
>>> functions, and requests with address and mask both zero, are not 
>>> checked.
>>> The mask is passed to firmware unchanged.
>>>
>>> Remove eeh_pe_inject_mmio_error().  eeh_break_device() is now used 
>>> only by
>>> debugfs, so build it only with CONFIG_DEBUG_FS.
>> [...]
>>> Firmware without the ERRINJCT services or class token no longer gets 
>>> the
>>> software-emulated injection; the request fails with -ENODEV or
>>> -EOPNOTSUPP.
>>>
>>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>>> ---
>>>   arch/powerpc/include/asm/eeh.h               |  26 +-
>>>   arch/powerpc/kernel/eeh.c                    |  10 +-
>>>   arch/powerpc/platforms/pseries/eeh_pseries.c | 334 
>>> +++++++++++++++++--
>>>   3 files changed, 338 insertions(+), 32 deletions(-)
>>>
>>> diff --git a/arch/powerpc/include/asm/eeh.h b/arch/powerpc/include/ 
>>> asm/eeh.h
>>> index b7ebb4ac2c71..f7743dcf75a4 100644
>>> --- a/arch/powerpc/include/asm/eeh.h
>>> +++ b/arch/powerpc/include/asm/eeh.h
>>> @@ -9,6 +9,7 @@
>>>   #ifdef __KERNEL__
>>>   #include <linux/init.h>
>>> +#include <linux/ioport.h>
>>>   #include <linux/list.h>
>>>   #include <linux/string.h>
>>>   #include <linux/time.h>
>>> @@ -310,7 +311,30 @@ int eeh_pe_reset(struct eeh_pe *pe, int option, 
>>> bool include_passed);
>>>   int eeh_pe_configure(struct eeh_pe *pe);
>>>   int eeh_pe_inject_err(struct eeh_pe *pe, int type, int func,
>>>                 unsigned long addr, unsigned long mask);
>>> -int eeh_pe_inject_mmio_error(struct pci_dev *pdev);
>>> +
>>> +/*
>>> + * Return the resource type (IORESOURCE_MEM or IORESOURCE_IO) of 
>>> the BAR that
>>> + * error function @func addresses, or 0 if it does not take a BAR 
>>> address.
>>> + * Config-space functions take a config register offset and DMA 
>>> functions
>>> + * take a DMA address.
>>> + */
>>> +static inline unsigned long eeh_err_func_to_res_type(int func)
>>> +{
>>> +    switch (func) {
>>> +    case EEH_ERR_FUNC_LD_MEM_ADDR:
>>> +    case EEH_ERR_FUNC_LD_MEM_DATA:
>>> +    case EEH_ERR_FUNC_ST_MEM_ADDR:
>>> +    case EEH_ERR_FUNC_ST_MEM_DATA:
>>> +        return IORESOURCE_MEM;
>>> +    case EEH_ERR_FUNC_LD_IO_ADDR:
>>> +    case EEH_ERR_FUNC_LD_IO_DATA:
>>> +    case EEH_ERR_FUNC_ST_IO_ADDR:
>>> +    case EEH_ERR_FUNC_ST_IO_DATA:
>>> +        return IORESOURCE_IO;
>>> +    default:
>>> +        return 0;
>>> +    }
>>> +}
>> [...]
>>>   /**
>>>    * EEH_POSSIBLE_ERROR() -- test for possible MMIO failure.
>>> diff --git a/arch/powerpc/kernel/eeh.c b/arch/powerpc/kernel/eeh.c
>>> index 2d7898ef6b8c..d4c018849787 100644
>>> --- a/arch/powerpc/kernel/eeh.c
>>> +++ b/arch/powerpc/kernel/eeh.c
>>> @@ -1571,6 +1571,8 @@ static int proc_eeh_show(struct seq_file *m, 
>>> void *v)
>>>   }
>>>   #endif /* CONFIG_PROC_FS */
>>> +#ifdef CONFIG_DEBUG_FS
>>> +
>>>   static int eeh_break_device(struct pci_dev *pdev)
>>>   {
>>>       struct resource *bar = NULL;
>>> @@ -1664,14 +1666,6 @@ static int eeh_break_device(struct pci_dev 
>>> *pdev)
>>>       return 0;
>>>   }
>>> -int eeh_pe_inject_mmio_error(struct pci_dev *pdev)
>>> -{
>>> -    return eeh_break_device(pdev);
>>> -}
>>> -
>>> -#ifdef CONFIG_DEBUG_FS
>>> -
>>> -
>>>   static struct pci_dev *eeh_debug_lookup_pdev(struct file *filp,
>>>                            const char __user *user_buf,
>>>                            size_t count, loff_t *ppos)
>>> diff --git a/arch/powerpc/platforms/pseries/eeh_pseries.c b/arch/ 
>>> powerpc/platforms/pseries/eeh_pseries.c
>>> index b12ef382fec7..c8466017d1e4 100644
>>> --- a/arch/powerpc/platforms/pseries/eeh_pseries.c
>>> +++ b/arch/powerpc/platforms/pseries/eeh_pseries.c
>>> @@ -17,13 +17,17 @@
>>>   #include <linux/export.h>
>>>   #include <linux/init.h>
>>>   #include <linux/list.h>
>>> +#include <linux/mutex.h>
>>>   #include <linux/of.h>
>>>   #include <linux/pci.h>
>>>   #include <linux/proc_fs.h>
>>>   #include <linux/rbtree.h>
>>>   #include <linux/sched.h>
>>>   #include <linux/seq_file.h>
>>> +#include <linux/sizes.h>
>>>   #include <linux/spinlock.h>
>> [...]
>>> +#include <linux/string.h>
>>> +#include <linux/unaligned.h>
>>>   #include <linux/crash_dump.h>
>>>   #include <asm/eeh.h>
>>> @@ -32,6 +36,7 @@
>>>   #include <asm/machdep.h>
>>>   #include <asm/ppc-pci.h>
>>>   #include <asm/rtas.h>
>>> +#include <asm/rtas-work-area.h>
>>>   /* RTAS tokens */
>>>   static int ibm_set_eeh_option;
>>> @@ -786,41 +791,324 @@ static int pseries_notify_resume(struct 
>>> eeh_dev *edev)
>>>   }
>>>   #endif
>>> +/* Size of the ibm,errinjct work buffer */
>>> +#define RTAS_ERRINJCT_BUF_SIZE            SZ_1K
>>> +
>>> +/*
>>> + * Look up the ibm,errinjct class token for a generic EEH error 
>>> type in the
>>> + * "ibm,errinjct-tokens" property of the /rtas node.  The property 
>>> is a
>>> + * packed list of (NUL-terminated class name, big-endian 32-bit token)
>>> + * entries, so tokens are not necessarily aligned.
>>> + *
>>> + * rtas.dev holds a reference on the /rtas node for the life of the 
>>> system,
>>> + * so none is taken here.
>>> + *
>>> + * Return: 0 and *@token set on success, -EINVAL for an unsupported 
>>> @type,
>>> + * -EOPNOTSUPP if fixrmware does not advertise the class, -EIO if the
>>> + * property is malformed.
>>> + */
>>> +static int pseries_eeh_get_errinjct_token(int type, u32 *token)
>>
>> Should we use rtas_token() instead?
>>
> rtas_token() looks up an RTAS service token by its name, whereas
> the tokens for "ioa-bus-error" and "ioa-bus-error-64" are error
> injection class tokens embedded in the "ibm,errinjct-tokens"
> property of the /rtas node.

Ah, okay, I get it now. Earlier, these were statically defined:
https://lore.kernel.org/all/20261023073642.59657-3-nnmlinux@linux.ibm.com/

Now you are fetching them dynamically, and IIUC, the kernel
fetches them for every error injection.

Given that they are not expected to change, could we fetch them just
once, cache the data, and reuse it for subsequent injections?

- Sourabh Jain

>
> This property contains a packed list of class names and their
> corresponding tokens, rather than individual RTAS service
> properties.
>
> Hence, rtas_token() cannot be used directly for these class
> tokens. The RTAS service tokens themselves are already obtained
> using rtas_function_token() in pseries_eeh_err_inject().
>
> I think retaining this helper is appropriate here.
>>> +{
>>> +    const char *name, *p;
>>> +    size_t namelen, remaining;
>>> +    int len;
>>> +
>>> +    switch (type) {
>>> +    case EEH_ERR_TYPE_32:
>>> +        name = "ioa-bus-error";
>>> +        break;
>>> +    case EEH_ERR_TYPE_64:
>>> +        name = "ioa-bus-error-64";
>>> +        break;
>>> +    default:
>>> +        return -EINVAL;
>>> +    }
>>> +
>>> +    p = of_get_property(rtas.dev, "ibm,errinjct-tokens", &len);
>>> +    if (!p)
>>> +        return -EOPNOTSUPP;
>>> +
>>> +    for (remaining = len; remaining; ) {
>>> +        namelen = strnlen(p, remaining);
>>> +
>>> +        /* Need the NUL terminator and a whole token after it. */
>>> +        if (namelen == remaining ||
>>> +            remaining - namelen - 1 < sizeof(u32)) {
>>> +            pr_warn_once("EEH: malformed ibm,errinjct-tokens\n");
>>> +            return -EIO;
>>> +        }
>>> +
>>> +        if (!strcmp(p, name)) {
>>> +            *token = get_unaligned_be32(p + namelen + 1);
>>> +            return 0;
>>> +        }
>>> +
>>> +        namelen += 1 + sizeof(u32);
>>> +        p += namelen;
>>> +        remaining -= namelen;
>>> +    }
>>> +
>>> +    return -EOPNOTSUPP;
>>> +}
>> [...]
>>> +
>>> +/*
>>> + * Return true if @addr, a PCI bus address, lies within an 
>>> assigned, enabled
>>> + * standard BAR (BAR0-BAR5) of @pdev whose resource type is @res_type.
>>> + * Expansion ROM, SR-IOV resources and bridge windows are not 
>>> supported.
>>> + *
>>> + * On pseries, unassigned BARs are zero-based and flagged 
>>> IORESOURCE_UNSET,
>>> + * so they would otherwise translate to a bus range starting at zero.
>>> + */
>>> +static bool addr_in_pdev_bars(struct pci_dev *pdev, unsigned long 
>>> res_type,
>>> +                  unsigned long addr)
>>> +{
>>> +    struct pci_bus_region region;
>>> +    struct resource *res;
>>> +    resource_size_t len;
>>> +    int bar;
>>> +
>>> +    for (bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
>>> +        res = &pdev->resource[bar];
>>> +
>>> +        if (resource_type(res) != res_type)
>>> +            continue;
>>> +
>>> +        if (res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED))
>>> +            continue;
>>> +
>>> +        len = pci_resource_len(pdev, bar);
>>> +        if (!len)
>>> +            continue;
>>
>>
>> IIRC you mentioned pcibios_resource_to_bus() is not needed in v6 and 
>> region.start and region.end is good enough. So I would recommend the 
>> below check to be something like:
>> if (in_range(addr, region.start, resource_size(region)))
>>      return true;
>>
> My earlier comment in v6 was about avoiding the redundant BAR
> length calculation, since the resource-to-bus translation
> preserves the size of a valid BAR.
>
> We still need pcibios_resource_to_bus() to obtain the PCI bus
> address range, as the address passed to the RTAS error injection
> service is a PCI bus address.
>
> Agreed on using in_range(). Since region is a struct
> pci_bus_region rather than a struct resource, and we already
> have the BAR length, I'll simplify the check to:
>
>     pcibios_resource_to_bus(pdev->bus, &region, res);
>     if (in_range(addr, region.start, len))
>             return true;
>
> This also retains the existing zero-length BAR check without
> recalculating the resource size.
>
> I'll incorporate this in v8.
>
> Thanks,
> Narayana Murty.
>>
>> - Sourabh Jain
>>
>>> +
>>> +        pcibios_resource_to_bus(pdev->bus, &region, res);
>>> +        if (addr >= region.start && addr - region.start < len)
>>> +            return true;
>>> +    }
>>> +
>>> +    return false;
>>> +}
>>> +
>>> +/*
>>> + * Check that @addr, a PCI bus address, lies within a standard BAR 
>>> of type
>>> + * @res_type of a device in @pe. Must be called with 
>>> pci_lock_rescan_remove()
>>> + * held to protect PE device list traversal and PCI resource 
>>> consistency.
>>> + */
>>> +static int validate_addr_in_pe(struct eeh_pe *pe, unsigned long 
>>> res_type,
>>> +                   unsigned long addr)
>>> +{
>>> +    struct eeh_dev *edev, *tmp;
>>> +    struct pci_dev *pdev;
>>> +
>>> +    eeh_pe_for_each_dev(pe, edev, tmp) {
>>> +        pdev = eeh_dev_to_pci_dev(edev);
>>> +        if (pdev && addr_in_pdev_bars(pdev, res_type, addr))
>>> +            return 0;
>>> +    }
>>> +
>>> +    pr_debug("EEH: addr 0x%lx is not within any matching BAR of the 
>>> PE\n",
>>> +         addr);
>>> +    return -EINVAL;
>>> +}
>>> +
>>> +/*
>>> + * Fill the ibm,errinjct work buffer.  The layout depends on the 
>>> generic EEH
>>> + * error type, not on the firmware class token.  @addr is a PCI bus 
>>> address
>>> + * and @mask is passed to firmware unchanged.  Word layouts are 
>>> defined by
>>> + * PAPR for ioa-bus-error and ioa-bus-error-64.
>>> + */
>>> +static void prepare_errinjct_buffer(void *buf, u32 pe_addr, u64 
>>> buid, int type,
>>> +                    int func, unsigned long addr,
>>> +                    unsigned long mask)
>>> +{
>>> +    __be64 *buf64 = buf;
>>> +    __be32 *buf32 = buf;
>>> +
>>> +    memset(buf, 0, RTAS_ERRINJCT_BUF_SIZE);
>>> +
>>> +    switch (type) {
>>> +    case EEH_ERR_TYPE_32:
>>> +        buf32[0] = cpu_to_be32((u32)addr);
>>> +        buf32[1] = cpu_to_be32((u32)mask);
>>> +        buf32[2] = cpu_to_be32(pe_addr);
>>> +        buf32[3] = cpu_to_be32(BUID_HI(buid));
>>> +        buf32[4] = cpu_to_be32(BUID_LO(buid));
>>> +        buf32[5] = cpu_to_be32(func);
>>> +        break;
>>> +    case EEH_ERR_TYPE_64:
>>> +        buf64[0] = cpu_to_be64(addr);
>>> +        buf64[1] = cpu_to_be64(mask);
>>> +        buf32[4] = cpu_to_be32(pe_addr);
>>> +        buf32[5] = cpu_to_be32(BUID_HI(buid));
>>> +        buf32[6] = cpu_to_be32(BUID_LO(buid));
>>> +        buf32[7] = cpu_to_be32(func);
>>> +        break;
>>> +    }
>>> +
>>> +    pr_debug("EEH: errinjct buffer: type=%d func=%d addr=0x%lx 
>>> mask=0x%lx\n",
>>> +         type, func, addr, mask);
>>> +}
>>> +
>>> +/*
>>> + * PAPR allows only one open ERRINJCT session: while one is open,
>>> + * ibm,open-errinjct returns -4 ("already open") to any other 
>>> caller.  Hold
>>> + * this mutex across open/inject/close so concurrent requests 
>>> through this
>>> + * backend run one after another instead of failing.  It does not 
>>> exclude
>>> + * direct sys_rtas() users of the same facility, who still get the 
>>> firmware
>>> + * status.
>>> + */
>>> +static DEFINE_MUTEX(errinjct_mutex);
>>> +
>>> +/*
>>> + * Map an ibm,{open,errinjct,close}-errinjct status to an errno.  
>>> rtas_error_rc()
>>> + * does not know the statuses specific to these services, so the 
>>> mapping is
>>> + * local.  A -1 may be a firmware hardware error or a kernel 
>>> lockdown denial,
>>> + * which rtas_call() does not distinguish, so it is reported as -EIO.
>>> + */
>>> +static int pseries_errinjct_errno(const char *op, int rc, bool 
>>> is_open)
>>> +{
>>> +    pr_debug("EEH: %s failed: status=%d\n", op, rc);
>>> +
>>> +    switch (rc) {
>>> +    case RTAS_HARDWARE_ERROR:
>>> +        return -EIO;
>>> +    case RTAS_INVALID_PARAMETER:
>>> +        return -EINVAL;
>>> +    case -4:
>>> +        /* open: already open; others: not the opener, or not open */
>>> +        return is_open ? -EBUSY : -EIO;
>>> +    case -5:
>>> +        /* open: PCI error injection is not available */
>>> +        if (is_open)
>>> +            return -EOPNOTSUPP;
>>> +        fallthrough;
>>> +    default:
>>> +        pr_warn_ratelimited("EEH: %s failed: unexpected status %d\n",
>>> +                    op, rc);
>>> +        return -ERANGE;
>>> +    }
>>> +}
>>> +
>>>   /**
>>>    * pseries_eeh_err_inject - Inject specified error to the 
>>> indicated PE
>>>    * @pe: the indicated PE
>>> - * @type: error type
>>> - * @func: specific error type
>>> - * @addr: address
>>> - * @mask: address mask
>>> - * The routine is called to inject specified error, which is
>>> - * determined by @type and @func, to the indicated PE
>>> + * @type: generic EEH error type (EEH_ERR_TYPE_32 or EEH_ERR_TYPE_64)
>>> + * @func: error function (EEH_ERR_FUNC_*)
>>> + * @addr: address; its meaning depends on @func
>>> + * @mask: address mask, passed to firmware unchanged
>>> + *
>>> + * Inject the error using the RTAS ibm,open-errinjct, ibm,errinjct and
>>> + * ibm,close-errinjct sequence, with the ibm,errinjct class token 
>>> taken from
>>> + * the "ibm,errinjct-tokens" property.
>>> + *
>>> + * For memory and I/O load/store functions @addr is a PCI bus 
>>> address within
>>> + * a standard BAR (BAR0-BAR5) of the matching resource type (memory 
>>> or I/O)
>>> + * of a device in the PE; otherwise -EINVAL is returned. Expansion 
>>> ROM,
>>> + * SR-IOV resources and bridge windows are not supported. This 
>>> includes @addr
>>> + * of zero with a non-zero @mask. Config-space and DMA functions 
>>> pass @addr
>>> + * through unchanged. A request with @addr and @mask both zero 
>>> carries no
>>> + * address and is passed through. EEH_ERR_TYPE_32 uses 32-bit 
>>> address and
>>> + * mask words and EEH_ERR_TYPE_64 uses 64-bit ones.
>>> + *
>>> + * pci_lock_rescan_remove() is held while validating device BARs and
>>> + * snapshotting PE configuration parameters, but is released before
>>> + * acquiring errinjct_mutex and entering RTAS to avoid holding the 
>>> global
>>> + * rescan/remove lock across firmware latency.
>>> + *
>>> + * Return: 0 on success, negative errno on failure.
>>>    */
>>>   static int pseries_eeh_err_inject(struct eeh_pe *pe, int type, int 
>>> func,
>>>                     unsigned long addr, unsigned long mask)
>>>   {
>>> -    struct    eeh_dev    *pdev;
>>> +    int open_token, errinjct_token, close_token;
>>> +    struct rtas_work_area *area;
>>> +    unsigned long res_type;
>>> +    int session_token;
>>> +    u32 class_token;
>>> +    u32 pe_addr;
>>> +    u64 buid;
>>> +    int close_rc;
>>> +    int rc;
>>> -    /* Check on PCI error type */
>>> -    if (type != EEH_ERR_TYPE_32 && type != EEH_ERR_TYPE_64)
>>> +    if (!pe || !pe->phb)
>>>           return -EINVAL;
>>> -    switch (func) {
>>> -    case EEH_ERR_FUNC_LD_MEM_ADDR:
>>> -    case EEH_ERR_FUNC_LD_MEM_DATA:
>>> -    case EEH_ERR_FUNC_ST_MEM_ADDR:
>>> -    case EEH_ERR_FUNC_ST_MEM_DATA:
>>> -        /* injects a MMIO error for all pdev's belonging to PE */
>>> -        pci_lock_rescan_remove();
>>> -        list_for_each_entry(pdev, &pe->edevs, entry)
>>> -            eeh_pe_inject_mmio_error(pdev->pdev);
>>> -        pci_unlock_rescan_remove();
>>> -        break;
>>> -    default:
>>> -        return -ERANGE;
>>> +    if (func < EEH_ERR_FUNC_MIN || func > EEH_ERR_FUNC_MAX)
>>> +        return -EINVAL;
>>> +
>>> +    rc = pseries_eeh_get_errinjct_token(type, &class_token);
>>> +    if (rc)
>>> +        return rc;
>>> +
>>> +    /* The 32-bit buffer format carries 32-bit address and mask 
>>> words. */
>>> +    if (type == EEH_ERR_TYPE_32 &&
>>> +        (upper_32_bits(addr) || upper_32_bits(mask)))
>>> +        return -EINVAL;
>>> +
>>> +    res_type = eeh_err_func_to_res_type(func);
>>> +
>>> +    pci_lock_rescan_remove();
>>> +    if (res_type && (addr || mask)) {
>>> +        rc = validate_addr_in_pe(pe, res_type, addr);
>>> +        if (rc) {
>>> +            pci_unlock_rescan_remove();
>>> +            return rc;
>>> +        }
>>>       }
>>> -    return 0;
>>> +    pe_addr = pe->addr;
>>> +    buid = pe->phb->buid;
>>> +    pci_unlock_rescan_remove();
>>> +
>>> +    open_token = rtas_function_token(RTAS_FN_IBM_OPEN_ERRINJCT);
>>> +    errinjct_token = rtas_function_token(RTAS_FN_IBM_ERRINJCT);
>>> +    close_token = rtas_function_token(RTAS_FN_IBM_CLOSE_ERRINJCT);
>>> +
>>> +    if (open_token == RTAS_UNKNOWN_SERVICE ||
>>> +        errinjct_token == RTAS_UNKNOWN_SERVICE ||
>>> +        close_token == RTAS_UNKNOWN_SERVICE)
>>> +        return -ENODEV;
>>> +
>>> +    mutex_lock(&errinjct_mutex);
>>> +
>>> +    do {
>>> +        rc = rtas_call(open_token, 0, 2, &session_token);
>>> +    } while (rtas_busy_delay(rc));
>>> +
>>> +    if (rc) {
>>> +        rc = pseries_errinjct_errno("ibm,open-errinjct", rc, true);
>>> +        goto out_unlock;
>>> +    }
>>> +
>>> +    /* ibm,errinjct takes the physical address of a 1KB work 
>>> buffer. */
>>> +    area = rtas_work_area_alloc(RTAS_ERRINJCT_BUF_SIZE);
>>> +    prepare_errinjct_buffer(rtas_work_area_raw_buf(area), pe_addr, 
>>> buid,
>>> +                type, func, addr, mask);
>>> +
>>> +    do {
>>> +        rc = rtas_call(errinjct_token, 3, 1, NULL, class_token,
>>> +                   session_token, rtas_work_area_phys(area));
>>> +    } while (rtas_busy_delay(rc));
>>> +
>>> +    if (rc)
>>> +        rc = pseries_errinjct_errno("ibm,errinjct", rc, false);
>>> +
>>> +    rtas_work_area_free(area);
>>> +
>>> +    /* Always close the session; keep the injection status if it 
>>> failed. */
>>> +    do {
>>> +        close_rc = rtas_call(close_token, 1, 1, NULL, session_token);
>>> +    } while (rtas_busy_delay(close_rc));
>>> +
>>> +    if (close_rc) {
>>> +        close_rc = pseries_errinjct_errno("ibm,close-errinjct",
>>> +                          close_rc, false);
>>> +        if (!rc)
>>> +            rc = close_rc;
>>> +    }
>>> +
>>> +out_unlock:
>>> +    mutex_unlock(&errinjct_mutex);
>>> +    return rc;
>>>   }
>>>   static struct eeh_ops pseries_eeh_ops = {
>>
>


