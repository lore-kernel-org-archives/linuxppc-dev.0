Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC90F606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PInaMBpk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdPFR1Jcqz2xlh;
	Mon, 30 Nov 2026 23:57:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::f35" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796043467;
	cv=pass; b=feSIQumFASjLbjDYylv8SUrzQf+bMDauWruEAifIsik8vcyE7mSe2eFp1etT1b5Da48voIYf+MaKP+tAt0wECuCoRIVSe5JV3N8LDCV9YkM0Jrcmjiwf47UxP+T/f0NNWB3dzQBR5zlAKPmEJhCqHcVL3LC525Sesvozwd6klUGKF0e7SiCKG/xS7iy2ceF+uRM634tcxDIUCvttmc6hJUaPZC3uu4+BNsqcfH3r7wgjArK9009PCKcn4uLndiES9HDFPS8j4gX6QwyBr5CanCd6ZfI/sx/yO724NGIbNJRiGmmOkHwohWb8szzSt1VuRHtJWnzuT38iLipryQCb7Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796043467; c=relaxed/relaxed;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dZW/xdzFBPzlIIu9vQJotOSRvjmksPw1bZPGqRXcmL79e+WHhQF5zLys9ZwmvuYaBqvE3V8btoufcHO3GpJvFkcI5rEA74hIVimPu2Crmribtsks1f8bKptT/T8U48qW0LIn/c6/jzCVjHGHRdc08GAOOykL+2UDVBBu3sCUBa79/PmxJMy1SVAMkkvBzcDi3TYChydDTWBruBlq7lAPaQqUZ/iqnhBX0MydWUt0KVCXgvzSlhA2xkkLOkUOS/JyqO2YKFsGNc1+Un6pBiOpWUQ/dnLPShXKFcbqpvYSH7zFQJYBzu2KTBVCfNhRFIeEQg6sjuQd8kemZX9L1b3kXQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk; dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PInaMBpk; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f35; helo=mail-qv1-xf35.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org) smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PInaMBpk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=thegoodpenguin.co.uk (client-ip=2607:f8b0:4864:20::f35; helo=mail-qv1-xf35.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf35.google.com (mail-qv1-xf35.google.com [IPv6:2607:f8b0:4864:20::f35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdPFP41bkz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:57:44 +1100 (AEDT)
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-9213f004a14so137097846d6.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 04:57:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=T39fQ2jCuQN7ASS0HO4sLirAk9nEkXvEEx602XqGD1YzAByOGe9IVn6Jl0h5G4tgNQ
         7Gg56NlOHIirv4tuywIIRwD/xwtyE9EZKDZtULoHjD5H9gI6K4fMOoC/4lCdDo4ucTB1
         HBz5b8gvu/dhr3iDq93PN2b2a2ypm4oix8QeLlFOzv4TvJcna0dwGxOwiQySTcqg5a45
         7xLgI46BrUuQAiixM3EozBFxk5pYhrLbnpa6cW1AfYO1g4V2Ah3uqfK76FiX+FFumQLs
         fWsa9uHVwYgqvvYqcAlaFQNrC7MwalWd96mklX4h23mo4Vgj5tPka5jRrLPQf29vff6T
         Y02Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=jYMxh0U2kwBHtFV2mjhUqVCEV5AmnLY8c0i6ZUs7vlU=;
        b=ckO2AGviialjXm22QVlXMBvN/vLsQ+8Ia6WKs2LDJduPWaCdHPz2qbOvTLMd0zrVvN
         pD4B8oKo/7YCMTPcSoGjxMo1QIscKdIYDFY7gVcHfPnUd9ed5eZeWHbOlfqg+rZcgVyo
         9xjc19L/2FBe2O3j1xpa60WSdBiwgcFxzRGI2HF0L/A+kgV+8qjy7dSExDxZSpTMszxl
         kR6YkmrlwdEqqAHioi07nM8lAniX9cjGy2PwhPV45REl/fqNGVlBMWWMRremErhb82S1
         SXFSwjvxgB1jmnOkO3121KpDu49+UJQieOxBOK8piLUn/252Yh9bn88KrAQnZGwXR24C
         wiyw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=PInaMBpkSuD1buRWjNgnHg06qCPwTz8uNHD07T9vYBQa4wLRwJX+4ZmKsxXb9zcpNM
         4GjL6kKGaGipMrM9FQNuH5SrMDj83FeoXdqyCObd6s1R9vPRMajJ7O4Qs5uY3nxMdBYU
         8eMIW43sqHek6wKzMjp/WrCpasLJQM8Yx7FtvIOFXHVuXIG6Sg0SIWC0IpY3QV88fHvH
         G/iq3OKtwGk9wa+Ut1rUJwhbI6ArS0GAYBOu0bmRyvHkpykq8W3HLSOkAynynGtM/Fd3
         7KXrsEXq3XpJVB7QX51pSma3G4jiCKP75u/M7jlxYshezIoLH/YHj0RNq2zEDmU8+TGO
         f9/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=l9YkB7a6eIfygw42uRflYEaA0LDenAV0YbTcglZ0VI2AUgfknJmY60QadxCgyBJlWt
         pyg7ed5TKZfyLcJW+xnERIr8zGyIt44paZGkhTBOSbGnxfxW7YdSzU0Gb64Q9gWxFkiD
         yaZFwGkClDtxyJTB7LEe1ZIUrrc/YSf8XKGbnlKlCjx8BeKywbzCdNa7Qys0Y6kvZbdt
         fNTVwdf4LeSyx9ddOjmiSjwMyjUjyWs/uLb01yjPXg2yhtMkLXPKMM6g/Y0NQfOs6UEg
         Mlj/J/KaySEx5dmKSTxiXjgSrBTQP3MwGch7GrKyz9/EnXtv/3MA8EM39mOB44AlWa8B
         5cvQ==
X-Forwarded-Encrypted: i=1; AL+hErG5MkgTFLSKCjT3mIn9b5zDXe1UJQL3Kl8Ao/ialtBVqL0vxjD2CxZrU13M4SG6SctCqLtHFLzYzym4QQo=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9zBnv0D4l7xsmU8kOjq3EdoJpkafRfd8nvO5dno7+Alu59DDq3
	/0U6ZMO0UK1Zc3b2IskKn3MTv22pxzfv9LTmruAIPIiJQfvyd74ThfQJ1sJHyJyDeZl8gNEAYBm
	4R/2QkZXm9P0Af/FEYs91MLxk6L66MCqihrXppbvQHw==
X-Gm-Gg: AZFdTZc21+RYPhx3FnxG/tfoJ8isSgHKjAzQor+NQzmZmH13pJ0OJyoUtHBh7gWc9v5
	onHgz0QwV9xVTnJjzOE0hu5nc+2fWmgTpu+e2yD4EgofHSHaIjIB1zO4vGt2+5LqvYlUitIQT3q
	zZCfemAqQvvM52iYKviuDMd2cPOcFHbDkOcY+UgJoJWmB7D2UqD62Cqmc+6vwYTBOmFGL0z2Z2C
	8hn9Eqix6WUDGg23/D7C0NDxLP/MhTqdTmXGlkNr1iCiw86VuiGGV/pCJqxCTZc7FdeqssbQdQK
	4G18tKajTEf62UVgadm0QdTFxntF0z97d+hsFdCKXH6209DBrq1xMs0svf3ex5rTVcYy6mZzaBK
	SiJJh3qLdezccfM8z6KcZjT3wVH2VQEEvOv/RtPOGbjOor3eBKAMTNFEXZnB7CowWpCgh6bB020
	Xr/HElXxuCMoe7CB9CfZsxE/fr2i0lG9E=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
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
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.

