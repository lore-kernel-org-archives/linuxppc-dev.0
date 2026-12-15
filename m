Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08BA606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 06:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpRjH0Jsxz30T2;
	Tue, 15 Dec 2026 17:19:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797315586;
	cv=none; b=UT0ZyJGdmlGTcDu484uRcHSUiWY+Z+32hhlncY0z0TGwbH86dpuT2u8WQa4su/RZjOGJmLV8T4z1K0mtWtPtoR9RkClfWzasviquxaWRjW+/vPGlt0r98rbqxISB8m/RRfWsodnvPuL1JUEIFy1bw66ZMqBL1nooDX90rHg3iz/C9IOhucgRR82abRUXsyHSYHGY5yR+QfPey/5C0oXq3wlgKEATo+xNk+1DzVPJh+L8uZ1wjHfIYmzH6qofEFfE7C3IqrIZ1+KH82WaySgtE3G3d3C80xGFkeO8BufHEJBpVz4ywOkfKcGqxbC4HJVNkCsjXWItjMVbKpIdB6QBfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797315586; c=relaxed/relaxed;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=IcIc4WbIwQg4i5XG0hpHmdj5fADBJo2LPnQIOogLMC1Z8YdPeUwgc7mXXkhkLSYKmnivoh/ezemQ7n7k0GvD/dUOYSL0nHMjMWs63c8S+eDcMgDsZN6in1pzGhW2A/B/OjN40CKte0MtYAWT+B7jBrcnX4g9dX2kP7EG+KHBd+QQH7B8kI4w+vWEXaRh9Nameb+Y18TMZff9Lbb2NAJBxVMZgp2PS1N9G2Hvc3bh2ZJKrtvskBTcCBl3JVajfhNMZgY1NWdgO7oHdaUBukQs/lQPdU69HdmMhqpXbkl1I+c76I4+kZbgcoWJBVyvmIVa8wHzvunPzYXkr+w3tzj0IQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mpilaniy@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mpilaniy@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpRjD2dwyz30Ng
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 17:19:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797315579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=PstqM4NWATkJmnYRkN5sITEOHodTzvEABWMqWwYgio1Z8N0ng3Z1/5WtQmx8sHK8+URuc7
	IM6otQtY4xWzfnvs3OriFubc9RHgjCFRxpxzoUOWbzTFbnjHiRGHZF5R8qVpIsQDXdFFu+
	LUOoTvaXqeZzN/WduPJkKGQn4wYsv1g=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797315579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=PstqM4NWATkJmnYRkN5sITEOHodTzvEABWMqWwYgio1Z8N0ng3Z1/5WtQmx8sHK8+URuc7
	IM6otQtY4xWzfnvs3OriFubc9RHgjCFRxpxzoUOWbzTFbnjHiRGHZF5R8qVpIsQDXdFFu+
	LUOoTvaXqeZzN/WduPJkKGQn4wYsv1g=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797315579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=PstqM4NWATkJmnYRkN5sITEOHodTzvEABWMqWwYgio1Z8N0ng3Z1/5WtQmx8sHK8+URuc7
	IM6otQtY4xWzfnvs3OriFubc9RHgjCFRxpxzoUOWbzTFbnjHiRGHZF5R8qVpIsQDXdFFu+
	LUOoTvaXqeZzN/WduPJkKGQn4wYsv1g=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-s8AHUW7RMze_C_y3MybWdA-1; Tue, 15 Dec 2026 06:19:37 +0000
X-MC-Unique: s8AHUW7RMze_C_y3MybWdA-1
X-Mimecast-MFC-AGG-ID: s8AHUW7RMze_C_y3MybWdA_1797315576
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so404102a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 22:19:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315576; x=1797920376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
        b=fYJu2FEVH/m2AA3pKMV2RREfYFtI0187gy+shn7bbwDJIZ8/06gYrNBoyss5puTRm0
         WXaKEfgQB52efe3j7YOJN+PNibjXb8j0lz9jPyqAl9iSoMeBiUWo0Pm0ipY+oNdlMN6h
         PEDriT1gml/GlaGVEDbM3OD7EKPXyuGHXzup4Fu5AcOPQ46uQbtXJjBj73rXxTKnNcpz
         s05I266IP0j26pGTN+/j2jqILpl3v5wZI0Y7gvWsz11IZ5D7H5qf+wbQyy72TGaZ3avT
         g95C+G+g4ZCDNH1ma0S/5A3amqiaw8fHCs6kuiDPszK5L23kLgXyE/TwnNL9kam73V2r
         ikZA==
X-Forwarded-Encrypted: i=1; AL+hErGgBV4Kx/iBrl5f1xWVt9xsFejqLd7MldQNmed8Uf5AFK+pwyTgnXFSSAiIi98zfcoLMOK1RKULkuPRGGU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHzN418/WuePUgEkmFlUzNsszHfTe90JxyF/1dbgu1NTxIAmnUR
	J2RbvEgZlQoSwendQH9L3aa2/rvRkqw2MgxY4fZvog+CMg41AD6gkKf5pCWge+4fERdJJ4XU2ii
	y8OaSEhyfbEAuqoOSEPKk3r5l1wx7Z8RK9iDChxyfUVSse33ErJeN7h2uBtsKNkooEvU=
X-Gm-Gg: AZFdTZdej8RpqsNkMbZmsQa2FoSdY2KJ+haLW7xyUZD2Qw5ou1kz9w6Lv5ob0OfzX1q
	SjOXNM8wqJ05Gwh0wvhGuqhtVE7Fm86u0C71hIp/0w+RFtAbMTDrY3DTxjfCb6jkGaSwLPDsia4
	vMTe0tIg1bPRpduEzjgk7sJthtA9A4gxQdwSXHzCRryFUjmom7O+/Mt1FBAogwoG8Q++7R+UeVm
	HdXaObxB2S9dd4Apyrln5Ub6LW1vYwhmSRa2IuegT8m0DhVyATu74JYUcfBAQWJuWHM/VUmDIay
	qScWEVGEay/tTQBME5ScYni/E4A9yENUjZFnK22jjAX83CqPb2tggd5ijasdFQMeVchLK3gSzW+
	6vWzfQv2kSIPY/cTna9xH6D/GCBnJcT7UmCvtoR23NFI1E5ZJfEO5HQuoQE0ijZpUoM7DkpfxUJ
	2zASSIL7Q6quP6uU+a/nTeW11lNEGljumnsrOaKb+ynfgZF/QNvS+hg10=
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684758a91.42.1797315575664;
        Mon, 14 Dec 2026 22:19:35 -0800 (PST)
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684707a91.42.1797315574738;
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm13293259a91.2.2026.12.14.22.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Message-ID: <d853ad68-cf18-4d94-89a2-d1a137a6693d@redhat.com>
Date: Tue, 15 Dec 2026 11:49:25 +0530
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
Subject: Re: [PATCH v4 0/4] powerpc/kdump: Support high crashkernel
 reservation
To: Sourabh Jain <sourabhjain@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
 hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
 venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
 kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
 akpm@linux-foundation.org
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fYUsK9OwqUu-uxu0btoZq-oLaEIJUC_GhCt-xNdgDds_1797315576
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sourabh,

On 14/12/26 2:05 pm, Sourabh Jain wrote:
>  Content preview:  Add support for reserving crashkernel memory in higher address
>     ranges using the crashkernel=xxM,high command-line option. With this feature,
>     most of the crashkernel memory for kdump is reserved in high memory regions,
>     while only a small portion (64 MB) is reserved in low memory for RTAS usage.
>     This helps free up low memo [...] 
>  
>  Content analysis details:   (-2.6 points, 5.0 required)
>  
>   pts rule name              description
>  ---- ---------------------- --------------------------------------------------
>  -0.0 SPF_PASS               SPF: sender matches SPF record
>   0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
>  -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
>   0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
>  -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
>                              [score: 0.0000]
>  -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
>                              trust
>                              [148.163.158.5 listed in list.dnswl.org]
>  -0.0 DMARC_PASS             DMARC pass policy
>   0.0 RCVD_IN_MSPIKE_H5      RBL: Excellent reputation (+5)
>                              [148.163.158.5 listed in wl.mailspike.net]
>   0.0 RCVD_IN_MSPIKE_WL      Mailspike good senders
> X-BeenThere: kexec@lists.infradead.org
> X-Mailman-Version: 2.1.34
> Precedence: list
> List-Id: <kexec.lists.infradead.org>
> List-Unsubscribe: <http://lists.infradead.org/mailman/options/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=unsubscribe>
> List-Archive: <http://lists.infradead.org/pipermail/kexec/>
> List-Post: <mailto:kexec@lists.infradead.org>
> List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
> List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=subscribe>
> Sender: "kexec" <kexec-bounces@lists.infradead.org>
> Errors-To: kexec-bounces+mpilaniy=redhat.com@lists.infradead.org
> 
> Add support for reserving crashkernel memory in higher address ranges
> using the crashkernel=xxM,high command-line option.
> 
> With this feature, most of the crashkernel memory for kdump is reserved
> in high memory regions, while only a small portion (64 MB) is reserved
> in low memory for RTAS usage. This helps free up low memory for other
> components that require allocations in that region.
> 
> For example, if crashkernel=2G,high is specified, the kernel reserves
> 2 GB of crashkernel memory near the end of system RAM and an additional
> 64 MB of low memory (below 1 GB) for RTAS to function properly.
> 
> Currently, this feature is supported only on PPC64 systems with:
> - 64-bit RTAS support
> - Radix MMU enabled
> 
> HASH MMU is currently not supported because kexec segments are loaded
> into higher memory by default when using high crashkernel reservation,
> and HASH MMU does not support booting kernels loaded at higher memory
> addresses.
> 
> To support this feature:
> 
> - CPU feature discovery is moved before crashkernel reservation so the
>   MMU type is known before selecting crashkernel regions. (Patch 01/04)
> - RTAS argument handling, allowing RTAS to correctly return to kernel
>   addresses above 4 GB. (Patch 02/04)
> 
> This patch series leverages the new firmware capability property
> ("ibm,rtas-64-capable") to enable 64-bit RTAS support and significantly
> changes RTAS call handling. Feedback is requested, particularly on the
> overall approach and implementation of the 64-bit RTAS support.
> 
> - The approach used for enabling 64-bit RTAS support
> - The handling and conversion of RTAS arguments for 64-bit RTAS calls
> - The RTAS call flow and MSR handling in 64-bit mode
> 
> The new DT property "ibm,rtas-64-capable" is currently not described in
> PAPR.
> 
> Changelog:
> ----------
> v4:
> - Do not introduce a new device tree property, linux,rtas-64.
>   ibm,rtas-64-capable property is sufficient. (02/04 – Haren)
> - Update the comment to clarify that the first memory block
>   added is usable memory. (03/04 - Haren)
> - Rebase the series on top of v7.4-rc7.
Sashiko has flagged several issues. I haven't had a chance to go through
all of them yet, but some appear to be legitimate, could you please take
a look?

> 
> v3:
> https://lore.kernel.org/all/20260824081202.264913-1-sourabhjain@linux.ibm.com/
> - Fix minor format issues 1/4
> - Handle the kexec where prom_init() is not called 2/4
> - Single API to find high crash kernel support 4/4
> 
> v2:
> https://lore.kernel.org/all/20260708143357.673251-1-sourabhjain@linux.ibm.com/
> - Detect 64-bit RTAS capability using "ibm,rtas-64-capable" instead of
>   relying on instantiate-rtas-64 failure handling
> - Add proper 64-bit RTAS argument structure conversion and return value
>   handling
> - Add dedicated 64-bit RTAS entry path
> - Read the actual "linux,rtas-64" DT property value instead of checking
>   only property presence
> - Simplify rtas_64 initialization and tracking
> 
> v1:
> https://lore.kernel.org/all/20251027151338.819957-1-sourabhjain@linux.ibm.com/
> 
> Sourabh Jain (4):
>   powerpc/mmu: do MMU type discovery before crashkernel reservation
>   powerpc/rtas: Add support for 64-bit RTAS
>   powerpc/kdump: consider high crashkernel memory if enabled
>   powerpc/kdump: add support for high crashkernel reservation
> 
>  arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
>  arch/powerpc/include/asm/crash_reserve.h |  6 +++
>  arch/powerpc/include/asm/kexec.h         |  1 +
>  arch/powerpc/include/asm/mmu.h           |  1 +
>  arch/powerpc/include/asm/rtas-types.h    |  8 ++++
>  arch/powerpc/include/asm/rtas.h          | 10 +++++
>  arch/powerpc/kernel/prom.c               | 29 ++++++++------
>  arch/powerpc/kernel/prom_init.c          | 17 ++++++--
>  arch/powerpc/kernel/rtas.c               | 48 ++++++++++++++++++++--
>  arch/powerpc/kernel/rtas_entry.S         | 17 +++++++-
>  arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
>  arch/powerpc/kexec/elf_64.c              | 10 +++--
>  arch/powerpc/kexec/file_load_64.c        |  5 ++-
>  arch/powerpc/kexec/ranges.c              | 22 +++++++---
>  arch/powerpc/mm/init_64.c                | 26 +++++++-----
>  15 files changed, 200 insertions(+), 52 deletions(-)
> 

-- 
Regards,
Mukesh Pilaniya



