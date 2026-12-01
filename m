Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E798606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQeBWAVG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf12M1jShz3cbl;
	Tue, 01 Dec 2026 23:50:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796129419;
	cv=none; b=FSYX5fcQXwgT5FLTu4Pf6x7SlCTpPuGLge6UWsSnTbbLFk0fxnFbQmRbDFMuNVxlRftW4zeBtXK8QUXwJe+SdYoXdzQlwo3t1zDn01EOXuF2izMCjTIseUNAqHnYoPy2TCHeC2aiK8hggRz7K7V98wgHBOBY4h0y9QrE/dTfafNVBLVvfNf8HvZdBEhZn4YSIWGW8FhMH8GLFuUjUeQEds7auRb3sjt2NX0KLVpK8UfzeD+CM160YxiVg46ZQsIw0pBp86vZLfe1mUJKmOmBJYmfztCIDz9zrHRa5E10ugwf5FScWNlOX/UJm8rP6DlfPbInkPWHTOwLp92OVo2R1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796129419; c=relaxed/relaxed;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MuEbKZyF4dHcWHXRpdpOfIbRDvkR15F3ylV6fzY5CIUg8cjryCXyj6PBlCeAA2y7hWZHLg86AnR+YEyQr0WGGkEECTDgz6FM2TbPH3SUr+d1g9/ToaQHarWmzCYe23hCFlDTW4tPgFG17K+JzReqREYU8oMDhbUqrKfG4xu6YQI4LneVF6OBOo9X6oWKrotMwJmmO/m2gJo1OA4E9UoGZR36K0ZwUmuwg9f9dt9/kAb88RAHjK3+8aftAZSv1o5Hce97bnzzJoQib19KEYubHoZS5xGJcp6uH3HYH1Z8du9DLMbd3ia7qhQpSdgywPd/JtCm8oJ4fwG2VRDkovFaSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQeBWAVG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQeBWAVG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com [IPv6:2607:f8b0:4864:20::132b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf12L2tbrz3cBd
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 23:50:18 +1100 (AEDT)
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3869f03af6aso11040414eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 04:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129416; x=1796734216; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=fQeBWAVGqO5doqyNbMwqLKqLlMK9W6Q9R3Ps/BRj3omexXOTd8wsnsxyU46Nh2zZuZ
         s7XJ5CUzDF3YE6t6zwBOMnko6q/hDnzWFaP0NCpUtmN1kEKg5JjuFCrlgLthBUhrRCCX
         onu4qwuLXmuXt8Q/qI8rwbvvi8fYC35ATHrMmXYOc0ftXp242K2GghXAPkoyT9a5hx2P
         4aAmhykayXoDJS6vCYM1Ik4PxU//p7UE4Tvz8VNZKizjd6pbM4ltZlu6NCmhhJM6OdKl
         PZq745yze0jz5fEqL3TEnqoJmsJZ45juzqxf0z8AUW7bkOtrJERc/DOECIY7CDO1rBw/
         aw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129416; x=1796734216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=EFaWqaHVX74QdnYcuXtgBAVwJy/9jdPypnMB2O2ldW2EZYEMWKoFlvgVcpkx6ZW20u
         DaHiNe0XijBDcf2jnrjur+GdVso0I2RHc1qnwZGR0nnH879pgJn78bAl4yMtWnEyUvxm
         BSbB5CokcEtiy4CDe3O5kOVv68WvG5YXKEEc3N186luIlaGzWpbX8apYrsv4r4Gga9Nt
         rE+ywitF3OcipGnmHvJCq2pzYuIYbmVeba3ZHbIn+TwfQx0hrreZIIp6lozYW7vbA2Pr
         TmeUeBJWZ6XlT2lTF4Gwszlf227m1lX/KP6aY1llyXh0qgYgQd8ja8z8+F3uXBTvLvus
         FOSw==
X-Forwarded-Encrypted: i=1; AL+hErFOE9qef/QpSNkGnJyOXH/k6ZPTKQ5iTjy+/xgRWBW7EHgopKhkZ6o/0uRc9MrK8lJrlUlfDEzh/x7TaRE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/Ct8xUfn6oZ6ifcu81+tOzXd3j/L1EkaL0W+JR6FOsUQSbBslU
	EAJGaOAnVJJ4kaS+nwD2r53arkzCis9+w87OC6h4Dq2Ld5L1ql5wcVPh
X-Gm-Gg: AZFdTZdiv1PEiWiwPVCoietoQ1Q/6mHctQnbhH4IHqqPUe3AJWj6stgEhaF7/bzf1lf
	ljxEKhfpmA8WjEPmFWuSkpvIyYHjh/rdNIuXtJEYq1wql51XiHe/LbhucN9Pe8nhnF+qbFEmKzw
	NR4OhJYKcWMcx2lQKwt9lTmnkF3Cj+P38R/VHuRGsx6HrD/RgZq1IAI6Z0d0f1j3RI3rTsKjkSA
	9x1YGNk2mDkqadCAsR+1KKq++OfbLV70e9tmbzQzbRsgGHPq3RsmL1nCrs7kA72DijUtxyTwmWT
	FIPM0m875BSDM8YHr1C0C90kPpBlOx3Jf4oSPtO0lNjLQoq390N6axU3kSA3eW2lso4Qc2JN3sg
	kCZgXplDToigZxU55lgh3hxx6Ouvy4FzLJmzh/JojUbTZqat1NrNx3SwU2XlqMzEqb9J8ZgemF6
	f8BOlMaLOxC4GywqeI9aInQIpH8tVtmksZVeI1QsjTEvTWmkYXWjrMPoEa0v5M08vH40uquSWDZ
	zNcoKlM1MW+Sm9a1h/vpzQFMrJH0vQCs/0nSN9ah2+1mtuv/mKNlFRlNzT0ERgTAlozDa5QO54r
	nk8TyLam5rxKJW3b43BmwXDLpGLWv7vl1+5FLfC9q4Hwx+td9iaF2qkYmQYD2fiaOfxa31TS0g=
	=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr34944333eec.12.1796129415913;
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm35338231eec.27.2026.12.01.04.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix codec unregister handling
Date: Tue,  1 Dec 2026 12:49:53 +0000
Message-ID: <20261201124953.3129-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <8733sh1lk4.wl-tiwai@suse.de>
References: <8733sh1lk4.wl-tiwai@suse.de>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj

