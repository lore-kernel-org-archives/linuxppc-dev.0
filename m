Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DAB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fIORYa/J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZyt1J48z2yrN;
	Mon, 07 Dec 2026 19:29:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796632182;
	cv=none; b=ojtzida/dfxRanssjzaypgmeDbtRd7CjEDHnvDzFd/vOr8vJ83BWZJiQWBMX0bBoXMa8AQIy2Lagg79D4Up2lNnXajgQhWkLyGXfrorL68oHoupOw0OnJ1eEJ2ZsRcbyLVYbhoMBBkckGfL/MzqB+K47fZzl5XAOMVM3j0wHRsc42gp02crNz83z5hEF0Zd2aqjkXqcwtaM2ELNY+RTYNu9MHjVistdlOZiFI7pKwjO+9pOZwt6Yc0ScWNjCD8fIcLUv80UILRu1EmD+czAk6idEaqDO6LTHeFjAMeCqkCoxH8X03bnp1zQSpOZVxqsQy3biqN8hPBPnOi9kcPt4sA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796632182; c=relaxed/relaxed;
	bh=FBmCDBPraveOTqDK4uRYaPQH6vdvji+Znq4jAU6Snew=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XsME0v+e9X4NDgxuECt0B/c8IumfMFmhlk/4g/AgX+tVnWnNti80LxW4ORM2sCxsh6FT8Am+bntPVg55OexrZLYA1m4qRMNPEkVtUbL3uF77qLDAO7gjLda32nIVMSIJXwpTqh6erlCWQucpKYbe32rmcbLOhJZswsyq6Ks4H2QMGggyf09ZYqviKlUOq8oCaYRmqX0uNK49LkSpqBZTjNURTT1/6050sASgmIgGKPi10uXrtToRtRFhOG0P8u5vvF5MzB9yizUGRzRfctbrdA5cu0L0xqsKTWB2tnhs6SogCixgGHEWIzt8b0J9bGdzEYGsf0y0Cmz/ZEfEsSHTwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fIORYa/J; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fIORYa/J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZys2Tz5z2yqx
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:29:40 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770EFm1501004;
	Mon, 7 Dec 2026 08:29:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=FBmCDB
	PraveOTqDK4uRYaPQH6vdvji+Znq4jAU6Snew=; b=fIORYa/JlgyoUhvVb8NmPZ
	iVbVItlnvS4tTwBTalh6jBe+IuWlpnlcPDDH97yoL8DAgCWodGeRvStFPLhoZP4b
	sVnhyetW6/3lglqe2IqeXQr9PRCGnu2t/Vys0/WVEnravUubdrlWgLsFFdF36S/9
	+uSfq0p9iJoXkOi+49oahsRcPFur7h+TbmgbkoX6PWWvjHawX2AQm0KsQt9Nc34Y
	rgJ5BwkeLCuvWbzOFJBX4sY+Z8WxxHAREdCjsjr2wLL9fB7jtxmNc6Txy+rk8wuY
	yCNUSqzR1E6wS8L1G8iCnHlfgkzye25F+FVB4PrmC8LWWLOHU56ol3FVI5hSTMiQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3qt04-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:29:01 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nadv1397537;
	Mon, 7 Dec 2026 08:29:00 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmdhq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:29:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B78S6km7013076
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:28:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D32295805E;
	Mon,  7 Dec 2026 08:28:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B34AC58052;
	Mon,  7 Dec 2026 08:28:49 +0000 (GMT)
Received: from [9.123.0.66] (unknown [9.123.0.66])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 08:28:49 +0000 (GMT)
Message-ID: <fb1f5860-478f-40ee-a086-a3db7706b2d9@linux.ibm.com>
Date: Mon, 7 Dec 2026 13:58:48 +0530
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
Subject: Re: [PATCH 1/2] PCI/MSI: Allow opt-in teardown of per-device MSI
 domains
To: Thomas Gleixner <tglx@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin
 <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Radu Rendec <radu@rendec.net>,
        sbhat@linux.ibm.com, harshpb@linux.ibm.com, gautam@linux.ibm.com,
        Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
        Vivian Wang <wangruikang@iscas.ac.cn>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        Jonathan Cameron <jic23@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Farhan Ali <alifm@linux.ibm.com>,
        Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
        Yuanhe Shu <xiangzao@linux.alibaba.com>,
        Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
        Miles Krause <mileskrause5200@gmail.com>,
        Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
 <20261204164141.20530-5-nnmlinux@linux.ibm.com> <871p7tluey.ffs@fw13>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <871p7tluey.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXzFPUqquf84VP
 Ryc7LtJygS0vWnRleaz57ELEa7AHRsYQgkpZ0CoQI6F7IwdMeX3Ra3m7Zh49+NYNISTt4hA7KlX
 qZjEu5DxdYtHFM/Pi/55eeXs6YpXLMtrArVcc0/wDCZ7exLNiiuppysXX2qY3tkbaZ285vZkgYN
 4mraOEFb7ItfimoafS391ypcc1ST1815ToqhdH4eW3ho2/vuu9XJEkalYCGk7VSfgqb4xXnhXmO
 k/R2vfA/CEE+L4Wy/m2vT4p/C7rrVLb1BAqVr9DzfNTByIS8nQkmMCP8oM+lGpLN3cvwn9KpyMX
 RcvtVCBfOFV5NuHV8yaJtdJB/T9SK2XriVf34ij/MxKvDPm1N7Y2MTKetg1aMuMc/C6xjfvgte8
 tleb9ivslnwkPKPxTRPqaSNQtiWQGQ+u0PhTJ82b48gTmYZ2FZ+9JbjBS56goKC5ndUJsjaQL5L
 kRm1bj/e2KsFbGnR5ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6AHXOZnkjL2O
 J4i4TB3pcaRxr0yprNKmpC7iOrYMatngD5qYGR22EdoPMPmp6m6GYZMRIXBBqsDq0Vuy0pCPjm+
 D0kM+mw1duXAdXAhW9TZsCOSBWE5B18=
X-Proofpoint-GUID: yZkdJfjXuh-f4pkiBfF4_KlZIvjde7ad
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b166e4d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VF89TBGp9xJ9QyARkd8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ZPPEnCSUoMChWJOBqw8WanxvuHP_rENZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Thomas and Bjorn Helgaas for the review and the suggested changes.

On 07/12/26 7:32 AM, Thomas Gleixner wrote:
> On Fri, Dec 04 2026 at 22:11, Narayana Murty N. wrote:
>> diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
>> index c18559b6272c..b042c92e1114 100644
>> --- a/drivers/pci/msi/api.c
>> +++ b/drivers/pci/msi/api.c
>> @@ -56,6 +56,7 @@ void pci_disable_msi(struct pci_dev *dev)
>>   	guard(msi_descs_lock)(&dev->dev);
>>   	pci_msi_shutdown(dev);
>>   	pci_free_msi_irqs(dev);
>> +	pci_msi_teardown_device_domain(dev);
> 
> I don't see a real reason for doing this locked. If there would be
> concurrency vs. device teardown, domain setup or interrupt
> allocation/free, then the domain teardown is the least of your worries.
> 
> The other two functions require the lock as they access or call stuff
> which has lockdep checks inside.
> 
> The check for the condition can be done lockless if done right and the
> domain removal itself takes the lock. So keeping it held around the
> whole thing is pointless.
> 
Agreed. The additional locked removal and flag-query helpers are 
unnecessary. I'll keep the descriptor lock around interrupt shutdown and 
IRQ cleanup, and use the existing msi_remove_device_irq_domain() 
interface for the subsequent conditional domain removal.
> Also this function wants to have a _cond_ in the name for clarity.
> 
Agreed. I'll rename it to pci_cond_remove_msi_device_domain().

>>   void pci_msi_teardown_msi_irqs(struct pci_dev *dev)
>>   {
>>   	struct irq_domain *domain;
>> diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
>> index 8a0133a6a286..0e0a977d0a20 100644
>> --- a/drivers/pci/msi/msi.c
>> +++ b/drivers/pci/msi/msi.c
>> @@ -465,8 +465,10 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
>>   	for (;;) {
>>   		if (affd) {
>>   			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
>> -			if (nvec < minvec)
>> -				return -ENOSPC;
>> +			if (nvec < minvec) {
>> +				rc = -ENOSPC;
>> +				break;
>> +			}
>>   		}
>>   
>>   		rc = msi_capability_init(dev, nvec, affd);
>> @@ -474,12 +476,18 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
>>   			return nvec;
>>   
>>   		if (rc < 0)
>> -			return rc;
>> -		if (rc < minvec)
>> -			return -ENOSPC;
>> +			break;
>> +		if (rc < minvec) {
>> +			rc = -ENOSPC;
>> +			break;
>> +		}
>>   		nvec = rc;
>>   	}
>> +
>> +	scoped_guard (msi_descs_lock, &dev->dev)
>> +		pci_msi_teardown_device_domain(dev);
>> +	return rc;
> 
> So why not leaving all of this readable, split the function into the
> pre-checks and the loop. Call the loop function after the prechecks and
> react on the return value.
>
Agreed. I'll move the retry loops into separate MSI and MSI-X helpers, 
following your suggestion. This will keep the prechecks and 
terminal-failure cleanup separate while preserving the domain across 
retry attempts.

>> +	/* Remove the PCI device MSI domain on vector disable */
>> +	MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN	= (1 << 11),
> 
> That flag is a misnomer and it has nothing to do with 'vector disable'
> as the code tears it also down on allocation failures. Also there is
> nothing PCI specific about this. The flag is generic and can be used as
> a condition to signal this to device domain management code,
> e.g. PCI/MSI.

Agreed. MSI_FLAG_REMOVE_UNUSED_DOMAIN better describes the intended 
lifecycle policy without making it PCI-specific.

> 
> As I said above there is no reason to retrieve this information from the
> actual device domain. The same information is available via
> 
>         dev_get_msi_domain(&pdev->dev)->msi_parent_ops->required_flags
> 
> with a few sanity checks obviously. Similar to pci_msi_domain_supports().
> 

I'll use the parent domain's required_flags with the appropriate domain 
checks, rather than inspecting the instantiated device domain.
>> --- a/drivers/pci/msi/irqdomain.c
>> +++ b/drivers/pci/msi/irqdomain.c
>> @@ -19,6 +19,13 @@ int pci_msi_setup_msi_irqs(struct pci_dev *dev, int nvec, int type)
>> 	 return pci_msi_legacy_setup_msi_irqs(dev, nvec, type);
>>   }
>>
>> +void pci_msi_teardown_device_domain(struct pci_dev *dev)
>> +{
>> +	if (msi_device_domain_has_flag_locked(&dev->dev, MSI_DEFAULT_DOMAIN,
>> +					      MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN))
>> +		msi_remove_device_irq_domain_locked(&dev->dev, MSI_DEFAULT_DOMAIN);
>> +}
> 
> You couldn't have found a more random place to stick this in? What has
> this to do with setup/teardown of the interrupts? The domain functions
> are further down, no?
> 
Agreed. I'll move the conditional removal helper alongside the PCI 
device-domain management functions.
> Something like the uncompiled below should just work.

I'll use your proposed diff as the basis for v2, verify it against the 
current tree, and validate the MSI/MSI-X retry, terminal-failure, and 
domain teardown paths before posting the revision.

Thanks for the review and the suggested implementation.

Regards,
Narayana.
> 
> Thanks,
> 
>          tglx
> ---
>   drivers/pci/msi/api.c       |   16 +++++---
>   drivers/pci/msi/irqdomain.c |   11 +++++
>   drivers/pci/msi/msi.c       |   87 ++++++++++++++++++++++++--------------------
>   drivers/pci/msi/msi.h       |    1
>   include/linux/msi.h         |    6 +++
>   5 files changed, 77 insertions(+), 44 deletions(-)
> 
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -53,9 +53,11 @@ void pci_disable_msi(struct pci_dev *dev
>   	if (!pci_msi_enabled() || !dev || !dev->msi_enabled)
>   		return;
>   
> -	guard(msi_descs_lock)(&dev->dev);
> -	pci_msi_shutdown(dev);
> -	pci_free_msi_irqs(dev);
> +	scoped_guard(msi_descs_lock, &dev->dev) {
> +		pci_msi_shutdown(dev);
> +		pci_free_msi_irqs(dev);
> +	}
> +	pci_cond_remove_msi_device_domain(dev);
>   }
>   EXPORT_SYMBOL(pci_disable_msi);
>   
> @@ -195,9 +197,11 @@ void pci_disable_msix(struct pci_dev *de
>   	if (!pci_msi_enabled() || !dev || !dev->msix_enabled)
>   		return;
>   
> -	guard(msi_descs_lock)(&dev->dev);
> -	pci_msix_shutdown(dev);
> -	pci_free_msi_irqs(dev);
> +	scoped_guard(msi_descs_lock, &dev->dev) {
> +		pci_msix_shutdown(dev);
> +		pci_free_msi_irqs(dev);
> +	}
> +	pci_cond_remove_msi_device_domain(dev);
>   }
>   EXPORT_SYMBOL(pci_disable_msix);
>   
> --- a/drivers/pci/msi/irqdomain.c
> +++ b/drivers/pci/msi/irqdomain.c
> @@ -282,6 +282,17 @@ bool pci_setup_msix_device_domain(struct
>   	return pci_create_device_domain(pdev, &pci_msix_template, hwsize);
>   }
>   
> +void pci_cond_remove_msi_device_domain(struct pci_dev *pdev)
> +{
> +	struct irq_domain *domain = dev_get_msi_domain(&pdev->dev);
> +
> +	if (!domain || !irq_domain_is_msi_parent(domain))
> +		return;
> +
> +	if (domain->msi_parent_ops->required_flags & MSI_FLAG_REMOVE_UNUSED_DOMAIN)
> +		msi_remove_device_irq_domain(&pdev->dev, MSI_DEFAULT_DOMAIN);
> +}
> +
>   /**
>    * pci_msi_domain_supports - Check for support of a particular feature flag
>    * @pdev:		The PCI device to operate on
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -421,11 +421,30 @@ static int msi_capability_init(struct pc
>   	return __msi_capability_init(dev, nvec, masks);
>   }
>   
> +static int pci_do_enable_msi_range(struct pci_dev *dev, int minvec, int nvec,
> +				   struct irq_affinity *affd)
> +{
> +	for (int rc; ; nvec = rc) {
> +		if (affd) {
> +			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
> +			if (nvec < minvec)
> +				return -ENOSPC;
> +		}
> +
> +		rc = msi_capability_init(dev, nvec, affd);
> +		if (rc == 0)
> +			return nvec;
> +		if (rc < 0)
> +			return rc;
> +		if (rc < minvec)
> +			return -ENOSPC;
> +	}
> +}
> +
>   int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
>   			   struct irq_affinity *affd)
>   {
> -	int nvec;
> -	int rc;
> +	int nvec, rc;
>   
>   	if (!pci_msi_supported(dev, minvec) || dev->current_state != PCI_D0)
>   		return -EINVAL;
> @@ -462,24 +481,10 @@ int __pci_enable_msi_range(struct pci_de
>   	if (nvec > maxvec)
>   		nvec = maxvec;
>   
> -	for (;;) {
> -		if (affd) {
> -			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
> -			if (nvec < minvec)
> -				return -ENOSPC;
> -		}
> -
> -		rc = msi_capability_init(dev, nvec, affd);
> -		if (rc == 0)
> -			return nvec;
> -
> -		if (rc < 0)
> -			return rc;
> -		if (rc < minvec)
> -			return -ENOSPC;
> -
> -		nvec = rc;
> -	}
> +	rc = pci_do_enable_msi_range(dev, minvec, nvec, affd);
> +	if (rc < 0)
> +		pci_cond_remove_msi_device_domain(dev);
> +	return rc;
>   }
>   
>   /**
> @@ -799,6 +804,26 @@ static bool pci_msix_validate_entries(st
>   	return true;
>   }
>   
> +static int pci_do_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int minvec,
> +				    int nvec, struct irq_affinity *affd)
> +{
> +	for (int rc; ; nvec = rc) {
> +		if (affd) {
> +			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
> +			if (nvec < minvec)
> +				return -ENOSPC;
> +		}
> +
> +		rc = msix_capability_init(dev, entries, nvec, affd);
> +		if (rc == 0)
> +			return nvec;
> +		if (rc < 0)
> +			return rc;
> +		if (rc < minvec)
> +			return -ENOSPC;
> +	}
> +}
> +
>   int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int minvec,
>   			    int maxvec, struct irq_affinity *affd, int flags)
>   {
> @@ -847,24 +872,10 @@ int __pci_enable_msix_range(struct pci_d
>   	if (!pci_setup_msix_device_domain(dev, hwsize))
>   		return -ENODEV;
>   
> -	for (;;) {
> -		if (affd) {
> -			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
> -			if (nvec < minvec)
> -				return -ENOSPC;
> -		}
> -
> -		rc = msix_capability_init(dev, entries, nvec, affd);
> -		if (rc == 0)
> -			return nvec;
> -
> -		if (rc < 0)
> -			return rc;
> -		if (rc < minvec)
> -			return -ENOSPC;
> -
> -		nvec = rc;
> -	}
> +	rc = pci_do_enable_msix_range(dev, entries, minvec, nvec, affd);
> +	if (rc < 0)
> +		pci_cond_remove_msi_device_domain(dev);
> +	return rc;
>   }
>   
>   void __pci_restore_msix_state(struct pci_dev *dev)
> --- a/drivers/pci/msi/msi.h
> +++ b/drivers/pci/msi/msi.h
> @@ -117,6 +117,7 @@ enum support_mode {
>   bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask, enum support_mode mode);
>   bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
>   bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
> +void pci_cond_remove_msi_device_domain(struct pci_dev *dev);
>   
>   /* Legacy (!IRQDOMAIN) fallbacks */
>   
> --- a/include/linux/msi.h
> +++ b/include/linux/msi.h
> @@ -567,6 +567,12 @@ enum {
>   	MSI_FLAG_PCI_MSI_MASK_PARENT	= (1 << 9),
>   	/* Support for parent startup/shutdown */
>   	MSI_FLAG_PCI_MSI_STARTUP_PARENT	= (1 << 10),
> +	/*
> +	 * Flag to signal that unused device domains should be removed. Not used
> +	 * in the core code. The flag is set for code which manages device
> +	 * domains, e.g. the PCI/MSI core.
> +	 */
> +	MSI_FLAG_REMOVE_UNUSED_DOMAIN	= (1 << 11),
>   
>   	/* Mask for the generic functionality */
>   	MSI_GENERIC_FLAGS_MASK		= GENMASK(15, 0),


