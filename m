Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A5D606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLy2FeK4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjht10p9gz2ySV;
	Mon, 07 Dec 2026 23:55:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648153;
	cv=none; b=j4qXgeB2KWdXliilJrQeXW26NYHj2dckIf6Kv9Wob5XtptqfcYylFFqFMjBwxM0N1/ExfOZVVBB8r+rHOwYYecPZWo1CyxLcswuQJvn9ff0rTGspbMp6oaC9K9rDk+Y1XZ19J0IdBvAhlP9yvJsE/IEn77lpDnr0Zj/iXTpeIzd2mI/az1FklwdyI2DtbQPCWyLWhYv5+4WaHZz+AR9mkS9q55M+FtDcLYursSh9iSoDeFt66BFnn+NSemn8I0xu2PKycZ9mNEWMFQGqEoZEyxDRkBLjV1ChigvtQbouA5iFk3GLXfAcpB2LqZqaSWqzsduRrp68bIJMEmrVAKgCvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648153; c=relaxed/relaxed;
	bh=BpAdgxpeThdMPvk2/bX7j06+fO/PjTT7O0iKq9WhBP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=mRcN6NgoX+4V4BL1cNq30UJq2XcjvS2u13hI5UfexwA2X79rU3wXwQ+0gvTH3Wjxo18Sm5lj3Z9z88Yk8q0MoKnrPKLlqNectmRp7ihhmd/aEZ6KOzgLUYWdwR5EAGYI0+2wI8jadltDtJ7klSFLm2DCQEpxKYcugp5miNYjPzy8P/i6pSr8QorRr8RslSPn/kUczqh67wjFYv6ZTGJcXHGpyKHTvV1MlVTDifceMteJsnSkddGPmbY1rFNV0KAmOtTrojXvul2kPKYSYRDFVvu18YvivTjtFZsS8yPb3Gbp0x3nCidApEUWxv536U681UJsOh4eUMAEEAjpDDmCNg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLy2FeK4; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLy2FeK4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjht03vSdz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:55:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A167B6205B;
	Mon,  7 Dec 2026 12:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFC61F0093B;
	Mon,  7 Dec 2026 12:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648150;
	bh=BpAdgxpeThdMPvk2/bX7j06+fO/PjTT7O0iKq9WhBP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CLy2FeK4/AYhYOeWu7SckOhNTAYvcoAT4Eb6ATc8B9PU2cCDHSHPOZQCQ0DjqnmFs
	 NUsCuM+ocQRegQoHjNmqSB4MaMIS0kIjxyII2R26dJDbeHIjCThNrfQ7OtV38W31ut
	 8mfcmCFaOdu03anveMD+5tBs87pDHfU+83fD+DfdiCaSfxYHAHFucMExPRukc2cC5g
	 pcX9YIiaGgh8L9zu2BDsqKS8wtJvJvPP4lUTSQeclpoqoqXUhlQkhS6HaoQFjF30JN
	 yOJKo8tombkVYFm0BJk6WdS08oCNSmAJ4znemRcbzC/VbvGigs4e1tRRTNjbEdf3Cp
	 LQFDbiru03EKg==
From: Mark Brown <broonie@kernel.org>
To: shengjiu.wang@gmail.com, HyeongJun An <sammiee5311@gmail.com>
Cc: Xiubo.Lee@gmail.com, festevam@gmail.com, nicoleotsuka@gmail.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
Message-Id: <179640766196.164407.4605590004601320199.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:07:41 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OaUD2mg9yskVzVKh0eNSAkYgeSGA0O4Bl0HhLRMPK5E=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1lz6yLvXR3BGC8vLc6l7LLTlUpZrXBbKYtq08rH8t
 2XBHLOfdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAihzoZ/sqs4Vyjs60mRe7T
 X94ZeptX/khvX6qntvW/4Yfjq7TU1q9n+O/0KT6wIPzEc6s5Hfv3HQlYo2Ns8XHSjusv5ly03W7
 jz8AEAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 23:33:57 +0900, HyeongJun An wrote:
> ASoC: fsl_easrc: Set firmware_loaded only after a successful resume

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
      https://git.kernel.org/broonie/sound/c/4a1aba941003

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


