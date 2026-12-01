Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2E1606AFFA
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttgwob3c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf10T1d53z3cBd;
	Tue, 01 Dec 2026 23:48:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796129321;
	cv=none; b=SpnXx7Ji7qA8OqWpQiCMqk4yCMjM0z8XSaC8vkofHX/PNkgwld5lUZgwQ8spBdaG0qZ12/sgoOCMOlLSVDFw7v+X6suX/X5vF9izeTaN3dsc7Ib1HqMZr5maCokLKNekJ/EaTiRiaRAqHmt+JjXvWm0uOb3sbWefNB4fVaLov1pqIT330L6/Zh9TCpAXYiLGRoY+pEo1JUpBVIYadtrMfKXCaI/3cUeBxcw6AT5FzmDZ7trg5WM8Ea0Eled7TK3IhEPfr2NwZ5+T40znWZ7stbKVvqU0TqHiajhsjMaGECo72Ki/B/N/qm1Z01bjDnU5wVLFwreLY/aTsUQ/eGeVAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796129321; c=relaxed/relaxed;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WhrAdE3fjfcFpQPb3XwDvZc5aD40NRlaGMhUgSKchqIcqKVwCyngK0JDPgmOKOjoUdLCDgFWtELeYZDhFezIyZgTb1hzaBLO5eZyWXQOm/Kij2Ipkg5Dk6HpRO+umMvwT8mXD2RycfXvefLojTIqWWCSlqlJS/JDmfF/n89aMW593NYh2QFyfIL2re+oe118dB1qMKOfrBfgBYltDwBIJ83VbHNmcmeGKE9Uf6/Sao2XUGYTnHKQHWwdgX8PeFp5xLnNEJX/bhTRniuGJVk2yw3uV/KElZV75ieK6QpZQXo+vyoo30wMSBH48x8PZL2UONlXv+nv0Qvv/EPKTrPSzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttgwob3c; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttgwob3c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com [IPv6:2607:f8b0:4864:20::122f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf10R5v0qz3bmk
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 23:48:39 +1100 (AEDT)
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1b5adf7eacdso70778c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 04:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129317; x=1796734117; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=ttgwob3cVupvn6F71v/ovtyXPwonnd84GbZ3F3eq6fT9Ynqn/F+yrPKAp2lIKP7tSu
         y8Pr+tMQC/43rBz6iwnYJZd/WyHk1CKqkUnkWXZQ9DJstaodK7ZV2Yci+XB0OyeTr7E7
         ToVKVgPLbTKyrK1D26UwGppuiiReY/pVCA5AoFAwObbgFMpqYt6fuDfltaGg2zNwcSTe
         Abv7h5G8SArQCF/9FzMij8XLGvq4XeBKCvK0clbQ/e+obcgyEBpaivy0SNf1PBD7ebN3
         tvYoKFiUEUgl4x7iyy0o8PSkRJA8wWKiuJyeKYWTCOd3P10ALcdufuVJFzR9z18LpYds
         T9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129317; x=1796734117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Wwa5vM64uwBjDmuWxFdilVws90AlxKIAlYde53UU0R+imH2RzQB+XiST+vjixK2+6H
         D2z591O3x0EuggIdt+Tx41Nq1B/GHyxZjr+uHzPapoxKyK94ORoYe4BHOnlpGMbKZ8th
         IA2kkiWF90+eWL2NDUqsBA611KcNSl3BPIWXjBzUQtHvZOPmJr/aSbh14ylecYDS1xSS
         KP1VsPlxgHSok23OI5HXXPF/lDWIX/6ftyUNSOkGoff9Ck8LHzp1ISExF9F9rivuMeIX
         Ca+cCjPSMoZCTvIxbpnpw4BW6/GoF4WEaEJz1ONugCN1bw5+V5EQFSTHegZY+OBQQdRe
         wwhA==
X-Forwarded-Encrypted: i=1; AL+hErFo7FK5dAfNeCIakb3FT15gNHoh+dFFSx7nkuaVOoO0gnLFkyg7B22cjkSgFlgnjXv1eVwzcXhmMfRHYr0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/mpkN5Xv0xOj3gtxCnprcDJT4lLp4YxbJeD4KDlpPDxqAogeQ2
	sD3J86igyNcDWnGlH/PDgP805o8xRJcI3lN3GWFaOp4MoH2jpFV4xPpi
X-Gm-Gg: AZFdTZew6p4BCMtKNAfCrofPHLnLehGvnaqJgecC6MOmMl4e5CV2kAcGmIquwSmmhQ3
	ghFpqbJ8dzQ/KnfU6AjubIPo446s+7y1ItqeDSGPhqC+JhZdxJED0AIVqVuzYi77tLhO7ch/Akm
	egWZsCUtMH1F72UrSp/vB52aOjPQvcB5+oLkBb9GlF3acgUgw3OFYiNhUHg5vTMdIC+fWcubNjc
	O4avWzuWStY+MnN4Y3ywHeBgMpjZR6Q6TsKIM6ayrWMFHwvqhUFAn+otqtwQMxwyFpt1CMtJD8M
	/rPB/y6Hligl27AOPlO65fRBWzKJWiZSpkalpPNG0MU/vqaEse1DSXx3p+nQxRxbDjM0I6GV0YQ
	/TkGz1fqHsgzzbW0BmPtl2mtcBh88a8ILVmNKbLozBiJXNOMnB3sczAV1BpA0CmeUkpeaMQ0fkQ
	yh/QrPtGoU45i2oAKvldtXLLnvbX6wtEDvIPTm6OA1wzUaw3sl958hOur7pF8dNYOxwiVYTncIe
	7260KuAHQYdTHOU1ydtDCXScpKjTrAJH6MAH1ZIawHI4aEZcNFiCi+6V7NYBteiNr3ghw5iZIiV
	XDGiwpRfcnnG1aWt2Ur9hWC0Fs3Ou/hJbGZXrfU8iSEMjcZodTG5
X-Received: by 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id a92af1059eb24-1b55689ab30mr45271573c88.17.1796129317551;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95159076c88.13.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Tue,  1 Dec 2026 12:48:15 +0000
Message-ID: <20261201124815.3066-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87fqwh1lxz.wl-tiwai@suse.de>
References: <87fqwh1lxz.wl-tiwai@suse.de>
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

