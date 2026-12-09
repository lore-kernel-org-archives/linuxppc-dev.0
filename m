Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2A7606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U+daGHuo;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkt7d3rHmz2xsW;
	Wed, 09 Dec 2026 21:56:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796813805;
	cv=none; b=hfxPQZXEnXOBd3uXUMCEs+j3J3DoRYZQNsz5HXMUx0ZYpKAe2eo6sZLKZ4WPrsrOevp+akqhc6XzKt5Im1b6eYSivE6eMTpPoR1yzYXFfYDOkL5ydEVJN1PdkIsZPS68hqyEQqSrzyYY5h4rbfDGvfiA8ubQ60MKqFr5LrRdnHH4Rkzsil39Tip7WgeWFv57XG6ovMYDbBZPBWgzy4a3akhqFttTxQxfj2LoDaLmYEuh+Lh8FzHMBmyzl1Qcs04g1QgFI7TbjDSe50fMpnqGwiqVfvo/tc1AbFXg3UW8enO8iFBPdBqlFrnEME6ab3+/VRtJhywONfXznrIbJ8wXIA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796813805; c=relaxed/relaxed;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=OwpqOTtHNbc/QlSNere/hZGrZDz+c/k1utbSHcVL2LWB3HrRNm+A8oRUy1+Z+N0ZMIG25bLP6ONccgPEHvZVmvCDYku5NQt8CCsa6VsaYf2i4S7lzJP6TZq+Guc0UJNTVRfr65+M4CaadKDbIbSfqurKoer26TFHTmOvO6Ed3wnZ4nkG4+tUKu1rBZzPEpwC+shuE+mog3up046BJEJJ3vwmiJGQoMs7kfiHGm11lo6QKbY3ptpurxUxQNb2JcvAtZ9jrY9UScaTqbvEN5ZEr2npmfKvnati/Bcoop/g7SWMI/m7yz4X0PfXBcX7Rm7MzOT+9QJfYZ83glntBSxKKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U+daGHuo; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV; dkim-atps=neutral; spf=pass (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U+daGHuo;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gm+OyfsV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkt7c1fzkz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:56:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	b=gm+OyfsVrUX+4QRWFtmCABMyaiCxB1I3acynv9llWK5k31QIuFA1Pa1QTHi+cbuI2vWgwX
	pSd3vVPZw3UOor1KUb/k4WtVAlB7yMw8LIo5dvhvLx9GhkvJ2feViKQxKHzQwXv1Fklfbh
	fE4MLP7zeKo1mD5jf0EdZQE6kiax2UU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	b=U+daGHuoNCHwBVKz+wSOQ2gJ7EynwbEyExBMQB0EiIfNbAbdmqULaWIN4z9ecIuGPPg5J0
	0HikuRxQp/J9RHW5+7fOw5Ryt4QB5imgSmd4dPL5+NVzuUA3ls6wDRDaMB1HrbSFxhRdKU
	x6r8fjxH4ekHwsQQjIUvmTrLB0CNDQM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	b=gm+OyfsVrUX+4QRWFtmCABMyaiCxB1I3acynv9llWK5k31QIuFA1Pa1QTHi+cbuI2vWgwX
	pSd3vVPZw3UOor1KUb/k4WtVAlB7yMw8LIo5dvhvLx9GhkvJ2feViKQxKHzQwXv1Fklfbh
	fE4MLP7zeKo1mD5jf0EdZQE6kiax2UU=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-655-xOC8DkTVNzmxbEGUJwLXYg-1; Wed, 9 Dec 2026 10:56:33 +0000
X-MC-Unique: xOC8DkTVNzmxbEGUJwLXYg-1
X-Mimecast-MFC-AGG-ID: xOC8DkTVNzmxbEGUJwLXYg_1796813793
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48df02b91f9so1336316f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:56:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813792; x=1797418592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
        b=nOGUuNa/+kMJaxPcTndRqJ25fqn+AY1Qg+bKkUBleN5Wo/LT6+Wr5b3jAzUDACvecY
         m5CTfrWjuInWDF8GhjIeHmE7jCgQSPXacEBJ7vojXzKDbKHFrGaSDeeOgLENj0KWmKQi
         c6v1v9g4emrvc5XknGSgVLz7K01Sv0lihUxBd/YGehmanzQY+TO/1Xsu7PVYk1iSDnLK
         xOubWsppxRH1/NyGhbkDGHq2tnTurqlYVWi5WEvOk/bFoQWgkvGkWyYUs/0Q403nxo+X
         su88xlUP/ICZiGkZWfUd9/HTMv10TlXqEv9e6ru57WrxNYoQKJVz92M1vGy1XCfWip9N
         kMLQ==
X-Forwarded-Encrypted: i=1; AL+hErFbekyG1AVI6Fjxd25FDYqpCyoDY0EByNH8lLHKLcA0rkgR8MN4MLgBogTAl6PsTdeopu0nYieD/2T0HJA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEzoQ/CBsFNS0Bjq+MnqeKj33Z1uXv/fU3x2NvGv+zvfpFMrULs
	nofCjcLXCIGzMFI2D/7A8PGG6gHT0iUqt0bowtAKhzzOzLk+X4igTdwBdVGgFA0nOENZi3RjpLg
	dCMGQrXiV8Jx4cRhJ/lGAOJ16GAEhzjCqYuqh3kvGmsDPTDGaaLgQwbaZ0yR4+k9y7CM=
X-Gm-Gg: AZFdTZdCGOX3nYVXv4ce6HgJJAN31gfJAaLohDxCNU/4SjLAcz4cIVuiqqE58XOvdxI
	SEwwQsZoZSdEj5mH4tKXvqTFLETeYvCCAtAHmZF4d/LpQiizgCkHEL1JexHm2tZPtESQ9lRmWdy
	vZFnINko5EMJUZ4OOmQQmmEAxdtFo3Zvvm6hvOfrwM4rd5Y/x1Y+6/X0/AA6kIXc9iqmQiOjM1t
	04IrNG2vVt0RKFVTVjwWc1LEJBZGs/MAxsRuuluv/GwmnlkyHJOVPpOEZIpIzbEzlxdN/RI/7tl
	t3IG6kzjzjZI0Y5ba3gwLwgp8Aet/pwG14fvYgJM4LQ0mP+y6KUbMCmtyfu3l+O9sJ9fKJpQW1r
	C1iuefsA93iOCExFiDVvt9NIo9r/5XnaFSHo6PDKzgjUDai5/g2nF8Ed98G49cLuhpp/0KB4DCD
	eOav2rnujb4Mh7EMo1tH8kUaDXDWbrR6K7wDbucvRC3Vk=
X-Received: by 2002:a05:6000:440c:b0:4e1:4a7b:d489 with SMTP id ffacd0b85a97d-4e14a7bd4abmr380545f8f.28.1796813792453;
        Wed, 09 Dec 2026 02:56:32 -0800 (PST)
X-Received: by 2002:a05:6000:440c:b0:4e1:4a7b:d489 with SMTP id ffacd0b85a97d-4e14a7bd4abmr380521f8f.28.1796813791949;
        Wed, 09 Dec 2026 02:56:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm5318601f8f.56.2026.12.09.02.56.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:56:31 -0800 (PST)
Message-ID: <263b85af-9158-4cca-98b4-0cbc18abbaf2@redhat.com>
Date: Wed, 9 Dec 2026 11:56:30 +0100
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
Subject: Re: [PATCH net-next v9 03/13] powerpc/pseries: Add hcall numbers for
 multi-queue virtual ethernet
To: netdev@vger.kernel.org, npiggin@gmail.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
 davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
 bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com,
 Mingming Cao <mmc@linux.ibm.com>
References: <20261201190216.62407-1-mmc@linux.ibm.com>
 <20261201190216.62407-4-mmc@linux.ibm.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201190216.62407-4-mmc@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WbYJt9zZ4XIKCoKbWcBDC_nkweCfjGYQid-FTZ83WP0_1796813793
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:02, Mingming Cao wrote:
> Power11 firmware can give a virtual ethernet adapter several RX
> queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
> buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
> H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
> (0x4A8). ibmveth uses the first two later in this series; it frees
> every queue with one H_FREE_LOGICAL_LAN, so the third only completes
> the set.
> 
> Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
> enabled_hcalls bitmap keeps its size, and KVM implements none of
> them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
> tools/perf powerpc-hcalls names will follow separately.
> 
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> ---
>   arch/powerpc/include/asm/hvcall.h | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/include/asm/hvcall.h b/arch/powerpc/include/asm/hvcall.h
> index dff90a7d7f70..3b3cc9ed20be 100644
> --- a/arch/powerpc/include/asm/hvcall.h
> +++ b/arch/powerpc/include/asm/hvcall.h
> @@ -362,7 +362,10 @@
>   #define H_GUEST_DELETE		0x488
>   #define H_PKS_WRAP_OBJECT	0x490
>   #define H_PKS_UNWRAP_OBJECT	0x494
> -#define MAX_HCALL_OPCODE	H_PKS_UNWRAP_OBJECT
> +#define H_REG_LOGICAL_LAN_QUEUE	0x49C
> +#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE	0x4A0
> +#define H_FREE_LOGICAL_LAN_QUEUE	0x4A8
> +#define MAX_HCALL_OPCODE	H_FREE_LOGICAL_LAN_QUEUE
>   
>   /* Scope args for H_SCM_UNBIND_ALL */
>   #define H_UNBIND_SCOPE_ALL (0x1)

It would be nice to get an explicit ack from the PowerPC maintianers
here.

Thanks,

Paolo


