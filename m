Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8143606A332
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZLZRDEe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjn0D2t7Tz2y2T;
	Tue, 08 Dec 2026 03:01:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796659292;
	cv=none; b=ZkbSABtv+y6zG/VTyG8642KvdDZo6cSNj8PBiyjGZVAAiSIkbfOtSAjvss4z8bDAHDIJKyuw3idXF44M+oHxf5tnZGOuHgUkaD8doS6pUfvVDW6a38GWgW30QPc+QY6lX4NBEfCCmJQ3DPIWzpI+MFaZ8/CEznpe6EohUkivtI8XOKXwkgbG1S5gMVUEizKOFMih/ywd45MUF18hNeQjRUFjYjCdIdurOVf9OdQykZksLdv1BUcRrNCFH3rdVKnmLXSWDcqmh5wfwn/P2o5Xe4r2mcqJtpzVAZCKhXnvldsD1HbIv4hO1wgXsW1A7FcNfJdDtEdF4VOjrn1YdkT+6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796659292; c=relaxed/relaxed;
	bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=GI6SZWFy1N/w2ff+4NmMB7RZ3kKvY4exNo8jZuWpmydx1aF2L9gHEnJNpNtYDl12Is8gSgU20U3doFJT77ljFiMO7BU7bVdadjnm7LX+z2qrb37iS1fPXoOv9OaaI/1rYz3Z01vGC512f16dRbuxxrKUDlQjk3nGAoM5rEP5+xd7XqiACm4tXGPbjDCk2fTiSjF2/Vpu5amghtJ3i/y2ufQTQv7tr5RByvRooeUg6HWr533oNEffWeJp7SP0fHAJRgaJlNVKSwiLrGVm0z6Vl2K7ySLXu64EwMBqPzjuiyjsiuQUJB0sMC1TBn4OILb+mcx8LpUtvqbgmjfdgxU0+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZLZRDEe; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZLZRDEe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjn0C10jxz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:01:30 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387486ad5abso6102815eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 08:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659288; x=1797264088; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=CZLZRDEehZCwZ70BOuOMmJP9r8SiI5Y8/2M79Myx3YDf/pSWC82+sYOVsK1rYqdokF
         RObM3qR/Kl9jgXp9P+PLNR82ezZ9FwdA0x6FLQ0Nu5xKriSmKBwNZumSStkivpUjDmeV
         LSL8KxQDYRGlHdcDtUfcJY94WnQQrEGr0Ypj+6+cqeR4Vio8qE4MgAprugXPY8s/fcK4
         dMWPdVIia+RMARMCC1g83Dch8tacN6jubRBEoc8Cdof92fT9cQN7OtFY7O8eUgSxSsma
         MqqgURGkf0x+r/ZSMBhJryC8bW7Xco7Tgx3bXMcvORXLog4lQ31mDLAx2Ga34d+gopwE
         NWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659288; x=1797264088;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=13WO/YRIuzOi41sj0LGGMsWZaPLIVWFRFz8NYcaaGyB8Ezbh7D3Zmz3nC4K2v/eCxb
         5Bw5hnw8RTPAwZ17838G88wmW9IBMkA4LamGXwBAQPM4RfF6TpqRHVZ+1mTHXRzpx2KF
         QU84dXIjsYv6my7ulZwMJWnCGtOO7xSGH1UgjN98IsY11AqF1eJ9pUhZWqHXvhPd3Mqs
         4V5Zs1fvO1RQBmyskB8oa4XBkCzUFvuO/1UYjRDC/ThOnu+v3MZZG7+3vlEU/XbXadh7
         14f5CRvy+IpPzcUko8i+Jc04/qYL2p+QJJHEw9sRCh7ikfHY5PXEcZAKtFH7LJy7hNO0
         XJqw==
X-Gm-Message-State: AB4q+uGY5qbkJRJwNODVkO9DCFvEbbBXVzIejWXwiwl4rysN6jwSNnRB
	im9u6F6j1Wh8eUvWhYy3HibNjFyNgVYUixpMltUhHwXoI7Jkl8ccUf36
X-Gm-Gg: AZFdTZdgILS20+e+D5w7ZPx3BchsZFmC4t9u0cdlOn+4adpr6rrIKJG3keYGnnl0WdP
	iExv10cp5cFxCbZpVr9u5NUA99ngRWKIszdVzWydRjdjBKjhwJe6k3EKqv38gYjdleR3sItiKPJ
	yXLeBAHNCaLuxdJ+LgFxIpVrmmkhoAz/f87LyRPTjWgsfmB+RzdkpQq07P0DNU1dQuFnQyTMBVA
	QBLufbelSptNjJ6XjovvLFmnVjgu27yOriQTSAy+vzcWpEL5SwFKumeGzgTUxx5xOVoimjXkvQf
	/79q6ihIbxOVXJSMJgDDZYL0RTUFjXKArF4+oB55bgQPDaXLD3EhSUZAUNJm/WIC8v/5nR4d1/Q
	AQoi3l76ziBgB2kfBTRSkRrCekeWK6k4t+d8SuSaL6n2zWBuQSkHaLRkaTdb7idQrcLMhas0wo4
	/eKaBG7ikUrMC4+ZKb0IozAbsQuypfu2kx71Pl3vWzMH9xW04VoGASjPSdWpmuW73MWqcxJkL3J
	TQRWrzlMZ8XwfOpDL67DXuoTpZy1NgytesJRgCeeL2793R7BBVEHGCDzD/1svfVav2SlylwM37N
	RVkQpCbZQPDWDG458XKPySmkKy4=
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr15389797eec.30.1796659288220;
        Mon, 07 Dec 2026 08:01:28 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm66980268eec.10.2026.12.07.08.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:01:27 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Date: Mon, 07 Dec 2026 21:30:16 +0530
Message-ID: <qzftulm7.ritesh.list@gmail.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Gautam Menghani <gautam@linux.ibm.com> writes:

> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>  qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
>
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>  swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
>
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>


Looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

> ---
> v2:
> 1. Use a macro with stringify preprocessor directive (Shrikanth)

That made it look cleaner.


