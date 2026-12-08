Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20BE606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 00:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZYLYppb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjzpV4400z2y71;
	Tue, 08 Dec 2026 11:08:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796688530;
	cv=none; b=KdFEW4tdVXFwX1Wx5G1j4NaxEk+IEQyyUECh31WXbM3W4p1oeRvrK/IFatsQRaoHFezG+oIYoDKEyrNRrnBSv6jpHLMJBFyPMP2n6zdKTTwCE7l7Fdg0MGIDZk8VDYW+PXGGyoDOlWpKiS1Br+h5JiaRx4PA9w5lw9vRTX1Xf9j2k4Nd4MgN7TVrOi8SzWcmkpW8qsKpj9KmerqqtoaJ5UgOVm30dx+/bU/rSoq2MCRMquB1zNG+yBCz7eaGZti3EvA65xUvBaCD3c1Iq5jbjfVVeN7HXPuZ1Ud4AWuLWOJzbqcr8jt9nOWyUd43MS5qHpNt6roRAazqP6dSkTm3Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796688530; c=relaxed/relaxed;
	bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=mLfqLwu5mxDUuoINRAhhKwTo1jYTgrgy+dX/HFpWU5OFEmVMTXf1BtPXV/TI7lGKOglKdMgkIdpJFYkusPUfRfYRA66g9/4RzYbBFImu1n5DFB5yVk0OrnhxmZDI2B9VomhAKDbIYsULT/o/FY24bB3JQ2fLpXIWNZc47/BCOZ7eBLrr901/9rHSjmuFB0eAauN4CMa0pSoaJ2dFo54FOBsj0kvEmTCUWBSv0FbhCxqakZVD5lutTa9/FQNJwbLNkGaZJDVOYT5p3keZeRpGri/ofxaqH2Vt4ptQAsd2+ZVsqR3W+kIVHU7o5BDRIZ63cmbLz4emeV5p+u6D+yJ1eg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZYLYppb; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=chancel.liu@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZYLYppb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=chancel.liu@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjzpT2rfrz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 11:08:49 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f02ee04378so34947915ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 16:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688526; x=1797293326; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
        b=bZYLYppbG7AeMQx8kK/+KTNv4XrYbNvQwKA/f2vfJx807EylOklzcnQ4ZzEnFpwXaP
         QAC3tjSdqqltpBKgiHPh6cOudAvh1oPIrOpyE3jM+faA+lCz8GQH8KHuP5nFeqp73zjH
         KdLVCDu3GBpyCwSNRSQZpOami5rZptFsr+CYz4+u3p2veaFRN733SzfosEdtGj6XwWZD
         F+vHy5gmR6kLATkMXTIFN/ktLzk1Hp4GFI4S8EsHaudIRHIu9Dulr8sTS84BYHMawgQF
         J0KOmJb93yppcc0Smg9ALqW6x90qHG235AeECukDPb0Fdm2NaeGg+wYGWC5Ht2BwUppK
         2Lbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688526; x=1797293326;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
        b=dA5zylNea59ReFG4kaoRrE84JQAS3JMXpYFBSOkpwkZEKA3tV3zVROj4Ed8g5s5kOa
         o775dR9IYtwSWfStQR8MwLDcjwfLSWJ+P45cL0t2squa43uUDnBDNxe4xDWjc8gTJkNM
         8o8JccxeUPz4QhJ4Hug2CwxQscni1/jJ6EDxGivF/Wwj5xmwKFipf+fjDTi+pHBkdNf+
         NdmPc5aS8aU15QYNcMy5r+dLKc6hbdfYhSZw3cjeN/AFO2/750HdIpvD+Im17/paEN7J
         nMBOOYoweZYhdbbOsIBMIL0GaqTli3+2eKyNhTW3EUd5Npw9xVx9Il4kSkHBY/5xKE10
         Wxkg==
X-Forwarded-Encrypted: i=1; AL+hErGdph/+f7s50AgAJOkWGC62JtK7dD2zPx6RBYxDPZZ7w6UK80dK0kLqeWNArsmoh2XBspRt4+0b42ICMxw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGYPRAZNq/KWQcRZfeRwyzg0ctOU9iseVKP2rT9BArpYBlmJ/nl
	bJlWIcSx323kFhJlmSf8MGfHja/WP+QZWpQacm0jlQ2MOI4RxOgV6/8H
X-Gm-Gg: AZFdTZfjxJHG+z14jGTTu9TkI6qw8OmVLpo3OmcFSZXw5DaWbo4xhecgvff5eZbJqWk
	ATer3iqIZxC9h3Aqk13LS2mZfozVGw3gJyMoALERIpGOibbP3KnPv6AM46Oi0mGeb5t6pE9eqwA
	njMPuvoIbDwVpj/88PApjmaYqGVroL4D4cuyR35XhJ52N+6WW9ZwpEIqIOxx1MMwo+QUbKblLp1
	XRHJ4frTATiUY7PDX1ilCOtwBzRVp43bob4leBJDK0hTgbMFywQdTyPdUFy+VSrByxaizLq1AMX
	DXrHA4E+1FtyTBCgtaLu37HjRNZs6zsx32gQd2kOf0l+nnpFV6MVSxzsbZu2Mfh/zPGIGDouM4I
	QP3Wq3gqd/yB+64fpsvj8EsCvCCVDEaYinNWSkcAKqrY89TIo/qgD/gMsWaKp5yHRS1o+QkmTkO
	oTZDG7PAcyAcQPSHQroOLZeILpUDlVSF+RuCBA0YFJXD4YjbuwM3mvw9OXTGNW3i9JGMDXBWYlH
	j7RikzegE2cYwQdvlJflBTcrnHYBx9hCKk6V1hWOj9HnICobsNab/g83JRfxmEXgL7q2n5x0YAH
	Cvi5JhNSRoqWzRziqfh2huHpL3vhp5qsH3RclfUwUi4l26U=
X-Received: by 2002:a17:90b:5644:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b7e55da249mr6173548a91.29.1796688526476;
        Mon, 07 Dec 2026 16:08:46 -0800 (PST)
Received: from [10.25.164.32] ([128.77.72.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm1319707a91.7.2026.12.07.16.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:08:46 -0800 (PST)
Message-ID: <52d0b20d-9798-46b6-bec2-5cb581448d0d@gmail.com>
Date: Tue, 8 Dec 2026 08:08:37 +0800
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
Subject: Re: [PATCH 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>,
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
 <20261207114353.491662-3-phucduc.bui@gmail.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <20261207114353.491662-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 7:43 PM, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Use devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically and remove the redundant remove callback.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Chancel Liu <chancel.liu@gmail.com>

Regards,
Chancel Liu

