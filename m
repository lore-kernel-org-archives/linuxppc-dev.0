Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA22F606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 02:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXT94wH4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk2tJ3yhrz2y7W;
	Tue, 08 Dec 2026 13:27:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796696840;
	cv=none; b=DYiyIeJ5UhOSLidjl4IVFKNY1Hy5Vf797/v0ZyZwM1jpHJxYzr3rlXDjoaMiDs/7S+gQX2rFF70LjwHHvbGhxdxF4HFQ9dRNFo9ioJIOO+3VfYpPgtDvxcwyB6//pIppHrrsgjDy5jcJmHoLW2yfMAytGEJOvTM6KPYYF9ywyMP++MtUAiGMA2UCucQifakKYRW8/QYkUtHMP+swVs78YfRdpujcst2HCmgyMZqrAHLzK3BdCOJ2B1DqKjD/l4FC3J+aCmgfhOizcbZPRrPpdIKtWIg3QsRLmrTmHgTZ4l76GfC68OVQjLSm70m75CgIDdVNt5aRRne0rJ7YMLyClQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796696840; c=relaxed/relaxed;
	bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=LEW251mDrHbqiwgWGNqlB3/q+Si/nn9CnZ/Av4WORD0vwdCckxv6pPMOnozyzzR1dG9jOZdADhggYqJyljnW5ZZGfs4/yhSTTK4DrtH+6gHhITcCMMTGU90+3TGpCg8ZCuStOPQnsIcfhGswYTwOJVgSYWtg8lDpIAluNyl0BadCdzS6vui6fKaaujBiRCHIii4bwPUHooxZ0x6QKP5FySRrEpfmeYJYegCUyw+DvALDXeQJ6inbNeUcO5BJh/QEUOwiWScCJTjkd1kliH4DcBfc677iVRlaJN+iAlcLcZjpzljbCQGxErGZoU6yBusn0zjr16d1bLGkTJwHZUo5IQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXT94wH4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXT94wH4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk2tH53hmz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 13:27:19 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-3869f03af6aso596322eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696837; x=1797301637; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
        b=jXT94wH4C04H1hdvlXHAgypQBqTQ3vpEgtcfRmUNvepmVmxgt7YliTZ6OwjVNKAPwi
         WOiJv5XG7LiNTI9NDt+NgzVmZBYwxy+uT/3qSMxMwWXxM+Rvc3pppJdfRZjE0cEUFDuk
         f45kqnWyzTeMH1edJOdpDkUBK5w7ZGmIUBISH67z6W7htcKxZt3+ppXtIdbfr7Gsy7Og
         C1MQYwOC+XlgRuyZMBUELrJtIX5EL8V6XyijJxdWapk51OwY7ZQDmpB5W9gNOEla1fmb
         Wk+XApdFuEZQeHbMuqW31Nr0UEba6Yhv225WJ/a81gerR3RrhWZycUD+UIMEzDZ+3uVK
         1wOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696837; x=1797301637;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMH1MS7zAO7s6DzLVmE3kIdMKEppVYp0PYBcAxSpauQ=;
        b=gJCtK3s+iywqsX9pJcv5P0aEdtETXFISCoPV/tvEGXLReKc/sNul1+Ta7YYhfMxSWo
         WUoXY4N2HAWNizvjk7N6DOEWsSeA8mvBMSH5lLAODyVZzm6KULKpXKGTHbuaDO2583Mf
         plu7vK+X1DvKfA6uy/6qEujstaz7/mALAglI85hxicV0lrdY6hFX/HEjvEuhUtmGWCcV
         ZVQOisaMHNGqs22XWt/qblOOxJTeh9rpbN4rxT4lurDTKulXeiUDfYwmPntm7WDDGotn
         HLiGmUPhYgZipvmzxAtjlTL57jsZLtP2Mh9PTrhUOk00N6AH3YqjC9S11mRijsL/s4sA
         lImA==
X-Forwarded-Encrypted: i=1; AL+hErHFW2WHx09N5vhPwrP94EcmKJYNi0bfH16fZ1mSwbG9BY/uWgqmX0y/ng4Qv5g6FARSrmdYADxCQ6GMt6A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEifkWjLde02yx7ramlbLvNGH1a3Rl2hqybbZe9Q4Dv1V3+6W7q
	2v+MCjOVO5ZBAeBuH4M8bisg//uvk9nx+Nc+sJOxsfUzch15yXq77iuE
X-Gm-Gg: AZFdTZeaT0soFxyqzY/iG/M+7dSsTfRXKrB5heb9FTk++fBrdOS1AgDG8nR9OmldeBC
	sGfgZ+bajADCcbAmav/fMfZRji7TzkA7kR/5akQeaTBUIgDoPNuHNqfcqEZV2IeHW4b1Afh7SyM
	71A5NgceDjDiqaVa8knAlgDgge2/ePlMWcqBCZckdV/RKjAhhuHdMghbJSlfP4Wm9+aXEq/w0fZ
	9iKw5M07FVXoYnR4+D8l7bHoDGcK7dp2GuDpzcJ+Y1c7nVZdsFFH6Z8+QxEeXlujCO3abZus/S1
	HpRaCn83wzAOlG5tiWE17nUgd6N7RVkAj1UE5u0wrmcko6dKPW6qqZwNTsUWpJ2dPU4kaDdhM15
	0Ez5qqewW5S1zWgGhz1mySV7uM2Qiqzc0dA1foAjfnfrKS/3e6k06eJCEQkkc1ieE4Hcc9Lq3lg
	u+kp52rggGY4j/CgLk9RgLIWzSb8OXGclcaPnqAXeGJvrz0KDiFkjb2dhridFx2SH3hKKC1Lnna
	veN+K4WplaP0alD5MaDzRic+Pp/IFMKS3XRSoRtGwddaYox9zEUsFrbd82r6xqzAYU+ZSwhH4pO
	PZ8Y4luRbkfcSAAbUa6JPB1J+b9X
X-Received: by 2002:a05:693c:8110:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389abb3ddd2mr1310070eec.0.1796696837319;
        Mon, 07 Dec 2026 18:27:17 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm48352829eec.8.2026.12.07.18.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:27:16 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Pengpeng Hou <hppiscas@163.com>, Jochen Friedrich <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
In-Reply-To: <179635151046.74470.3710088250720310471@163.com>
Date: Tue, 08 Dec 2026 07:56:32 +0530
Message-ID: <o6awv76v.ritesh.list@gmail.com>
References: <179635151046.74470.3710088250720310471@163.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

Pengpeng Hou <hppiscas@163.com> writes:

> The KM82xx board pin table omits the CPM I2C pin setup for a modular
> I2C_CPM driver. The later controller driver still needs the board's
> open-drain pin configuration.
>
> Include those pin entries for both enabled settings. Do not change the
> pin configuration of other boards.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 9239c89bc9c5 ("powerpc/82xx: mgcoge - updates for 2.6.32")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built km82xx.o for the MGCOGE PowerPC configuration with Clang 18 and
> W=1 and I2C_CPM=m. The preprocessed km82xx_pins initializer gained both
> port D entries, 14 and 15. No I2C transfer was performed.
>
>  arch/powerpc/platforms/82xx/km82xx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>

Thanks for catching this.

LGTM, feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


