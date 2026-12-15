Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925B3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1ZArjR8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpfXX1g8wz30hq;
	Wed, 16 Dec 2026 01:27:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797344876;
	cv=none; b=g/J7UgwOUXLDxxUGPs3wHttR2lFKc5PnPKIsLPbhrmLKEydQMhZ+YnV8uD7bxcR8/Hd5JZsPdBu+XM+3PaHBPwHW3BK+wW37De7Qi6DH7Ybcty6iJWKyd2xOGe467nYh67Jfc5a+hRYs/R/gHp/7VDrpKTDHrbllJLCqey/1PjbNYOCxoOKGbp6d4QA+doNGAfAC37nxy+tmJr5Aic8rg0dBUt2u8WfPvgm0/Hn+QmIgJUUEySCAY7YQ/txBwAjiSU1IgWr/xZAL2cJoDee8C9w+gH9XQLgsiEII+FMzjpqLF1VWG8bDMk6dgZHEVwZx4c64Q9U4ILYkVvtyT6/eGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797344876; c=relaxed/relaxed;
	bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=HkUGdHYfgZ6cLQa5hYlNk7hmxEl1H3dDqK4WKa/8Ep5+hKTl6uhCWC1KekNHNRlUsUZHjFYDsFVtaaFKGgmLKub8lzJ7ynYwDeV0UqSPo9dT9o3j7RlboTvQDdnmFATH/rbdVJxYYa8nmatdjKCDJAd2Qw1b3gOso5A8W3D7WDzoB+gtMy6bsiJTnsmOAi9Lmg05g/r2pQbpZ9/LS34s3V1lwS9IwAYHFI0u4GamvdWVaQRaKMLirDx+Ni1Jly+ABiysLbAs/BqlxAoz1rfDxoAhzJgjYpNTE/4u6yNg8/aTfXZtqnqSyKFylflHm15Mjmpj8NUbXLbtQIN24c0KVg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1ZArjR8; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1ZArjR8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpfXT51B6z30Tm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 01:27:53 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4aa5833c263so603518f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344865; x=1797949665; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=A1ZArjR8PeIyQAkqDnCtOoaLKtYO0cOoyM7M2eFZPU4uChw0dKzjNQEPliL8BXkZCP
         IH4eN08KYRrezNmwsLMCYfroH8JhjtsDm3asf9wCZHo/IlvVWfhXk50q93jVaXRz2taP
         ZfD90bLXPHlQB8cKB9+QbkBXBlBZ9AnVq8JvQw/MBi+rwm1RQzNafFsSbwotGFYHfvS/
         LHWvSIirvlFsaMyuQBvShFq0On9arsMQNhrxIrSIe+Q6ewPGNEtN1MBZW5EKThu3Nu96
         3wtTzjdB7v1V9VhOfvSrF6ihGzW3qKpsCgdVOSqa60bc2fGZszKaxogPKpnHIUTa9I2O
         UtCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344865; x=1797949665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=upz+LBkGze1Cyv8YUXFEIf19nZB14QG5fYVlbQQCv3Wfma0JLhqxqDlxW4Gv2qCFIl
         Ht9DSwmWrUCze3JAZg8aqd5PXegMof2kASvkZp4EFk/JYALjblkd+6/3DtqMIyRnzA3Y
         lM20EidugQo3bEc5DkcUrfP0K8KHMLypicm2Qy+qo2CQcFCALEzVdAH32Tj6EVql2oxh
         OhQGe9nCIUTIJAuAjuccorT0bdNQah+yqdMZRPeknp+/K7rJKNlL7MskvQgaqfMWBtU2
         qtIIDnWHV76iYXNhjSUE1ieYpEhn6oRe2uCOiXEBHdrzBqykpebFCxJrjRVtFyzYeJhB
         JgKg==
X-Forwarded-Encrypted: i=1; AL+hErHi+lxe08ZzH7D7J7VS/DCKSeKtdpL4kKuQ1sAiv289wFtLVvch1kd02VHTapGUh8lMs4B6ft+memVmpCU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGdNskYlwZ7dyHfE0FUATmGariaekmrwzCCHrNnKld4SZLUijB/
	LoeDDRInZruSp2PnbJDN1tpJIxyh2T42twaOTFOYCcjagQxysUe0VQDI
X-Gm-Gg: AZFdTZea+gmkBtxC6mLjb6Q4Dc//Htwhtns472JTCJngs1MMBCrB7qAevgQYkxnEfKr
	l4Uv/JnvEnXCn3DPgqpPaiiaQK5Qy9hdLF7ZaJC2LeWk5IVPFxp33dNDy46JpEu/t1uh7VWioRW
	KdHu+HNH+J4T8rj06O1m4qzLRcSFoPHaHP7HfNZPQ0b4AiOVCTMUHjKDwCMHNbzelufQPBU/ZHV
	LFHRH1uHcvttcaS/LM5CQbk1a/06sOvE/OtOvcTuamFTfDAJ5mjoQnZNOPK3Dh4Q3kkU+9cBHzU
	1FUMRooQNJd861Zk9bUJzljtLlj/hsTOkDld7PIcsTujQ6ziz130Cu1O1PX/pIUJO90jC/r1PMz
	Kq/vBirXja1OfCrDmoPzEE52KqzcIPOxxB97KUA1kgpqPejm9H1TDkleDyr2iO2po7gC6HuTGLD
	45scLAZrH9orOI4HfnWSd39z5/ej7f2jmmIaPcaoABwUuS9Lv5gn1b2EWdRPz9LcsclVxJTpasQ
	L6Dbkn8uUJp318tJQibJkHusaAEyFDhnaXSlNl3mvxDrqITthDwGoGQ/8s46JwkuhBli6f7QW+W
	PHKYz8EemFHQ1x4z+WuWKiwtlA26k7Aw8g5dtnybYTl7jxQ=
X-Received: by 2002:a05:6000:230f:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e55532f2acmr17317376f8f.4.1797344864751;
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3975259f8f.35.2026.12.15.06.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Message-ID: <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
Date: Tue, 15 Dec 2026 16:27:41 +0200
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
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>,
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
 <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 3:45 PM, Mark Brown wrote:
>> As opposed to other NXP WM8962-based boards, the WM8962 codec on the
>> MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
>> the PLL ID should be that of the XTAL and not the MCLK.
> 
>> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
>> +	.codec_dai_name      = "wm8962",
>> +	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
>> +	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
>> +	.has_pll             = true,
>> +	.codec_fll_id        = WM8962_SYSCLK_FLL,
>> +	.codec_pll_id        = WM8962_FLL_OSC,
> 
> The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
> over system suspend, that should be fixed in the wm8962 driver though.
> 

ACK - are you OK to have this fixed as a follow-up?

This seems to be an already existing issue with the codec driver.

I need to send some follow-ups for the GPIO patches you've picked
up yesterday anyways so I can try to fix this one too. Will need some
time to reproduce the issue.


