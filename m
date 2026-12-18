Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79510606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATefzJt5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrFrs6m9kz3bX3;
	Fri, 18 Dec 2026 16:02:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::630" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797570157;
	cv=pass; b=ASpxKyu/NRmsU6FtUY/j2LNIPmyxD+YXyIB6xQKwfbm8eZCjRsAAbf6y/zEIlW0t/QaXyzwEF+rGcPw/8F1PkeT5PMmlKs8h8jOmmcxAbz7p6fIGu/4En0DsolQsXmHMTwtbVUHrgthqIiLJwJTg3TJZxw8xU5vNoH5XOZcEfG/1yTgnNKL4MlRKXfuALnb5dQyU0wX+TKCpDT3bMsevonwC6rARCM6Gb9IAqJDqrKH1h8m0Dbi2dKXa6u8ZcBnsbqDB/uWxkRGJCjEh+ztjlngcMKvnN5ztZ4B+E3JR+5SgW9AgtlophXEDrXjlXGQXKQ4shUgo8BPvIxbZkiBVlQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797570157; c=relaxed/relaxed;
	bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=gLUsL6Sb29w+2j3vovcdNCuV/IRMkd+Y8MMusN3/d+/W+fjhYTw+fODeO/sNjFf2oM4+SalmJHY+W4/DhQ9debdQXrxDAeJ0JVEwknuvzqKqjspNZT2sjqOuKqsAYZzngkFkaaQcdanPbctHk35Y7C6Li/v2+Tc6r3EOMOhgUeuwJB6N9mBs32A7KE04rZfecKoWPMuoMuS0GuCsyRjSxBzUGwPfwxAAB8vyUQfXTLBRgPEd+qc4v/t3NH82blqYqPZMX2ijxnyXagnF8tI7Bvw32BToz+jcjx9L7w2mv6tQJFnZPx0QiUFmogaoW6DgB2GTHgIVuAJ77OSBQ0zcpg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATefzJt5; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATefzJt5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrFrr6tJ2z3bWn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 16:02:36 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f53ed6a424so10098665ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 21:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797570154; cv=none;
        d=google.com; s=arc-20260327;
        b=Dn56i1J1j697qIAV8U02uOlwk2Oe2avhFZsXBA5/zr9L0YwTEHF+RIURRhmxRn++EW
         EhqSi0NxiUnL/Jr+z5t65KOIYpGYmVN8K+WBSK0DDIF7Rurw7syTgE/mJa54KRyRWYWk
         EwX/VHplbsFm8FsgX+nibVFPvtEW38KTwniyBYs9M2XK2AC8N+umNNxdmt/bXcv0hkrH
         9T5yeJYqxod6mMP0zKIIEaSr5cPGe/woJgIZVaVsNBtjAwSk3HBnV2FGsr7V2FDqlU+R
         zsbLffRE9/yyBu401EbRqXOUuEtP38Iaj1w3M9hOIhAWO0FJ8vYPey6wLEbCoUjzThd9
         DPvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        fh=yno7duB/3BFccm3B/WyDuBHfz7GLdrYXqUlxLVkW/W4=;
        b=KTgoD/MF0Xp6x/4OmD2VbWfzyw31t+ZPjwZJ0jIcmkTeMIR7CmbvmYXWeWyH3DPGz3
         9zIQdfE+mVXrAhJ8/ohKUla6H/MaLX5AGSxkp209AL9M1MBGm1c8v210sJMt4EL9p05e
         21mB1Y0Wqc/R/KXNr6jygX6OD5cGbX+uXkRuotfxrqM4NOBBiEiOPCYqAAm//rAbbRFa
         U127ClBnU5pNHjHp5fILL1bgS0ytqipbQ6HX1AAXnIgoIox8oy0EHlSZ5y68HVmwnqZU
         SACOkXWkAG4jMZrESLENgaFSYjOGay+ChjKE7JggDDtU7BmXeewrPg9fs22GB5vSp9Us
         5KWw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570154; x=1798174954; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        b=ATefzJt5clsdsW3ZRaRdVsqgYGtq2cdsrXW+ZAVdTlvi5MkY1M8CAslhtiCW8oZVqF
         /mfmGJIbCLnguVgIxVGk3/vbFRvQI3xG4iW4OFGeq/a4odUuXkFB8w8iufJaYHJR6hEQ
         RanJC2CoJhk57b1xq2SmRzdKBdYwvBZDgqUw8FnmUUX+2mTX2Q14jkhaQ1YyCpy5UMX7
         D/dFyg6Bvxw6+Myce6kU0Vx1v+7ZgspinmBf3vAEBQLJuzMnkXvmRn403GZYB8WdCaau
         OZvCoxlOGULofk7khF096X7dZXe6s6+7RBQZBKKySFHRtJcWwO34BIb+0eK0HhV5RfQL
         H3pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570154; x=1798174954;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        b=VAoqQEKup7Gw3J8sO5fFo1gEphnbJQ39g6tGJ/W4zdpUEyz4JIkGPtb5UjNJKmSQid
         2nwbIBc6gap7MnBKGbGhMYPnXcbbpg/r2M5idbliMAaAcZHHlcJkdl8OwctzSmsFVCZ0
         hDKqXdnEml1xPa8tR55xpvpUIwe7eP2KR7qiTMGXtreEKaclTPjn4Eok4cK2E5xj5d6a
         grwfGN/5Oj+mUOU8vdntT72OMwacOFy0cJNYgDvi2vn2mXaE4RCvwr9bAzG2P4lTMh0Z
         X9iPBgExpWVu+p6aOMlS6eI1RxKodeZjxbKkHTv2pw7BnZLM6Sr7ro2K3JNf9HUbr1WH
         +y+A==
X-Forwarded-Encrypted: i=1; AL+hErFMl3gN4h3RSJOpPQc/FqhT7wFqY1GGBxBRJrBmr+ZiosAIjLFVYfynT6l4JeuY2Irlxg5lmkXlxYQ5f5s=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG9Eg/AwtIpln6pWSX/VxQPRyywuDEFqL8MjattiuWahsYyFALT
	9YXmH7hDLO/kv9LKvgginceGr+jbPRCUyFghujbc7nfpbN7/IRhTF8Gzg9OF2M4/U25jcvuwdRd
	HIUpxJWistkGJHIzYIu459mQhCy/Cdkk=
X-Gm-Gg: AZFdTZf7uxE6J8TFBDfsATuzcV+F1xmYBzNX8C2nNob1/U8X3mYLyAkF0dUnKPRuaWr
	P5refSB6a75ly6PduSwz9Ya1OMIu/tpoSMDKzWmg4z31CVbmcUMPva/F22Mwx1+j6fRfiuqcOnx
	Ul2/0BJ+ETQ8XuT34jAaQ/O+/QgC01KJb78Ea+xWkqO8OnEUaZRF3FBtBzSkdDeHZyk+Rn8hzRI
	gBD8a+pZ57rURr66lE3suoHf9dnU+w5ibYxJNxqGsqRXkvCP0WXP2BPOF1Y/0CoU2ob6qM8JFBo
	WRlMFJ/fDbS0Yybti1kH7brih+7swXY4UM43VhzbCdhTSOFo6PU+oAKZy87HHXrbrcpoI8O9Sr/
	PIy5m0xNIN7JyP/RjLDsQRhqREIpYhMjfeextG40sf8soAOHsknMkys+Y+/OJWQ7Sd7XF7oXROV
	hhHCRmq0dzuObnsaRRFCsd8cEHbzvs35gThbfqJGccVeXW0nDHxykd8xTolmXa/UuslOak7g==
X-Received: by 2002:a17:903:2f4e:b0:2ed:d1ff:fa8a with SMTP id
 d9443c01a7336-2f548b721cfmr36795845ad.36.1797570154059; Thu, 17 Dec 2026
 21:02:34 -0800 (PST)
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
References: <20261217001049.1309-1-phucduc.bui@gmail.com> <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
In-Reply-To: <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 12:02:22 +0700
X-Gm-Features: Aa3M54olfhoE3-_9twy6yNU8mAeag5Egl5Dg__UkjoDrl_bv7qR7Hc02-3cTH3I
Message-ID: <CAABR9nFarajVgXG5sLp-EWCvWKteLtpjvbtXYUfERREcLBrffQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource handling
To: Mark Brown <broonie@kernel.org>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

>
> This doesn't apply against current code, please check and resend.

I fetched the latest code and found that this series is already
present in your for-next branch.

Thank you for applying the patches!

Best regards,
Phuc

