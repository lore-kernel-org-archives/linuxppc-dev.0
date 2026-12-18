Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D13606A681
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 01:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr8kX7042z2ykX;
	Fri, 18 Dec 2026 12:11:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797556308;
	cv=none; b=b4agALE2W4wCWVtL1bI7cyKgGHCZgAL4rwtFw0t3Gc4khP+c3oN4cEKrTzVaGA4Rr2ffdID1DrWlsx7WZx4nuH5Pp6VS+quTuheDnOaySOZtLVgq0yCCW8P9BR1mrsNceIaWtV+Fv7xhAmFB7kPR3M/W+fcsME8UpfHR1ziQyXdfOCH/xOOzRo8y4QIFgi5gZBvs44oAlAhFj6U0IAfnLiWwbW5q9fNwWe2paBQbg2QAFQSJMgSj6Kh1dn7jqZmh/pMGXnAdyWCMAHR91fhbu3Prmkqp4KWsMMMKj68qVxdM4hMVOW+sPGTFSiwQS4gGcV5ZjWjNHvklidTCWG77HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797556308; c=relaxed/relaxed;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	h=Message-ID:Date:MIME-Version:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type; b=c6PAMqqDI/QatzUWBgxE5znjdmoBaBYLmjYxUBrNUR+tC9vzzHPhFKeRNIG7IxhBHtBTJXmMAjGz8lVLgzuWmOfEwOEpqusAOLWhzxTqpTReb2+09h3qrUPF4BCLFVBAO4jSrNefTjYP9R97cQBPOTFTvqPO8KcZLS8v9sIQMJiGaHKesRqyTTkaIFH6g2nTxzommSjN/ODxkfEu+WqUCSey6IKNrXrI/oCFD0mraVMcXsMxBZ8w94ujczdJ2rCp4+JVJiClcBwP/SBVIqfzH3WuZEmIRKC384/op2iMTU8JH/LvWKOixg65OpBOWHKotvLlWy6snqr5vvxqMGS4uA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP; dkim-atps=neutral; spf=pass (client-ip=113.46.200.216; helo=canpmsgout01.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.216; helo=canpmsgout01.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr8kT5K8Lz2ySY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:11:43 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	b=Jw6BS9gPvUvaiRf/KPH2cHi+4bFCW+Q7FwyvWjBcUkud3vzcW92E/MmFVwZ5jK9zZhPoR78iu
	PTR9YGTdkZPUfkiC5ca0q+pInxzozyflTrORmCz0mDPtBcJgZQmrSdHtkptLoAcaA5oScrC8U1u
	hOvFNp2C1JNEcjRfiMnd+ys=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jr8hk24XVz1T4mp;
	Fri, 18 Dec 2026 09:10:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7AE644056E;
	Fri, 18 Dec 2026 09:11:36 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:11:34 +0800
Message-ID: <c99fa4fc-c85a-4086-90b0-08a82c15d520@huawei.com>
Date: Fri, 18 Dec 2026 09:11:33 +0800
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
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
To: Catalin Marinas <catalin.marinas@arm.com>
CC: <will@kernel.org>, <mark.rutland@arm.com>, <chenhuacai@kernel.org>,
	<kernel@xen0n.name>, <maddy@linux.ibm.com>, <mpe@ellerman.id.au>,
	<npiggin@gmail.com>, <chleroy@kernel.org>, <ritesh.list@gmail.com>,
	<sshegde@linux.ibm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <robh@kernel.org>, <saravanak@kernel.org>,
	<akpm@linux-foundation.org>, <baoquan.he@linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com> <ayP7xut2AUUv3AJg@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ayP7xut2AUUv3AJg@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin,

在 2026/12/17 23:12, Catalin Marinas 写道:
> On Fri, Nov 27, 2026 at 06:09:24PM +0800, Jinjie Ruan wrote:
>> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
>> index a2a7c283b331..1cbb3c73c6e9 100644
>> --- a/arch/arm64/kernel/kexec_image.c
>> +++ b/arch/arm64/kernel/kexec_image.c
>> @@ -109,11 +109,15 @@ static void *image_load(struct kimage *image,
>>  			break;
>>  
>>  		/*
>> -		 * We couldn't find space for the other segments; erase the
>> -		 * kernel segment and try the next available hole.
>> +		 * kexec_alloc_contig() ignores buf_min and always returns
>> +		 * CMA memory, so disable it and keep buf_min.
>>  		 */
> 
> As per Mike's point, maybe something like:
> 
> 		/*
> 		 * kexec_alloc_contig() ignores buf_min, so a retry could get
> 		 * the same CMA block again. Disable CMA for the rest of this
> 		 * load and search from the current buf_min.
> 		 */

Thanks for the review, the comment looks more clear.

> 
>> -		image->nr_segments -= 1;
>> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +		if (image->segment_cma[kernel_segment_number])
>> +			image->no_cma = true;
>> +		else
>> +			kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +
>> +		kexec_rollback_segments(image, kernel_segment_number);
>>  		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> 
> I don't have a better idea, so:
> 
> Acked-by: Catalin Marinas <catalin.marinas@arm.com>


