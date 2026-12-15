Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5C4606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIjRW0af
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpbt02Rj5z3c52;
	Tue, 15 Dec 2026 23:27:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797337672;
	cv=none; b=GYS8uiiRDn4UGX3iXyYmHppXfur2q2OWK+pS3IAOC+d2myj2rXZudkxezhrcUxbNFaNMbwAVekc60nr7V7g/bPSLAbtwEZUD+QcCgzhAmXFzmBk8oCrcAbC0RyosFMqns+iMm6jo8B6S8MVZXFj6hubwWFD2ksFj+lTOCfJ7Jqa7kkPQlB2yFZ8/W4DHBheCSGTjA2Fq9g5rj3oWfjckZoH3tchSu1ZdtauF46Af0MHsibXChoXskgF79PPaQ/o24i6TnPtC/Enc7rcB/tf1HUQ2jzpZ9IBJAbJiPM2tnVSA6HMSpHNaSwuxy0xBmhEb35NK1BeC5pYilR5x/8//xg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797337672; c=relaxed/relaxed;
	bh=hBeQLSudWGjkjpkWsuuWacftvo1Vkfkasq3TqR1bp1c=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=jwIQPCwsHZbhqlv/XYw1vulu+BC09UZ/DABLuSXU0HmvQoSr2bDTSrJ3xE9cT9r2sJTKJRNIJLa3EQK47AUAr7D6LdIXS80MW/E8+6X7aWwa78AwMrazjCIRiiKq74K0ofNUTg64BI6emhhv1vUDtK2Wa9GPNMx8Wi7K9n/NEpiFRRUo0LAI/ET9wLTlWcwluiTThid3XQTXm0kxcPBxsLAFpyEBdB5fYErl3DvsCtIs0+vcEGqxo+9X3vxnXPqsEPBAtDtk76D+xnJ+aFHXZs4XOiqF/drrWYpVBRdbOrCAoZmH0Wa2//CjZ8ZD9Q+1LFTDVNb2gqr37yyIhLiZBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIjRW0af; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIjRW0af;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpbsz1ZLkz3c4P
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 23:27:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B57760EF2;
	Tue, 15 Dec 2026 12:27:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FC31F00936;
	Tue, 15 Dec 2026 12:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337668;
	bh=hBeQLSudWGjkjpkWsuuWacftvo1Vkfkasq3TqR1bp1c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hIjRW0afOE4Tf9N16OLGAA444o5GFALuPZhTb2VUzZnRm/Pwzs+GdgYoxjLXOA5o/
	 7oH+cUnerIN38OA9zCAzyj4OYwHuNrKYXA81cDTYnQSPIUV4/TQfmN1fnUISI5VFDm
	 HucoKrnGawx9Fh0iWInnB0glNh3wBBKWISPdSqFCJU6HAVCU97fyy6Ykt0BKS+QFfa
	 /kiAObF3MMCAnl+2cOdbc3VU1trPzC/3Ip1wERlY58zk7xc6WBn2ivoxOzOXJ+DiBO
	 daKqMtqGQkdS4gWQVWyUo1Tj7OoP5OGBKQU9CsOBgxYHmXSPR/KjBIBRp8HhTrKmOc
	 xxybz0NiyjBng==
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference
 in IRQ handlers
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
 Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261211114602.787526-6-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
 <20261211114602.787526-6-phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:27:42 +0000
Message-Id: <179733766259.5619.9751930454492429859.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=845; i=broonie@kernel.org;
 h=from:subject:message-id; bh=VQIQsuz3qjgJ8SYJxX6Gtqj2IhjC7qRsD9lQcqYE+gU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVjew1pSfXRixPWOF73ixah/VGce/GR8stpWxc/5UVH
 D95K6e1o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPJrWRkuB03s0crr03Qsk1G
 tN0/veP53F17b/ZYhSvs+M+/eKtcC8M/xZOyEU+dklvMDsYopdYI/XwWyVfaKdndqibi5rPS5jI
 DAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The MICFIL IRQs are shared, so the handlers may run while the device
> is runtime suspended, when the regmap is cache-only.
> 
> Take a runtime PM reference with pm_runtime_get_if_active() in each
> handler and return IRQ_NONE if the device is not active. This also
> prevents the device from suspending while a handler is running.

> @@ -1408,6 +1416,11 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
>  	u32 fifo_stat_reg;
>  	u32 out_stat_reg;
>  	u32 stat_reg;
> +	int pm_ret;
> +
> +	pm_ret = pm_runtime_get_if_active(&pdev->dev);

You need to sync with the interrupts in system suspend - it calls
pm_runtime_force_suspend() and marks the regmap as cache only.  If you
force suspend then sync before marking the regmap as cache only that
should do the trick I think.

-- 
Mark Brown <broonie@kernel.org>

