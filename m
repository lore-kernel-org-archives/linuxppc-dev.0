Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B181E606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSq3hDmn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhsw3CPQz2yRZ;
	Mon, 07 Dec 2026 23:55:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648148;
	cv=none; b=edU5YFhTiso2rgPvWPjDfdqXmK+wv0knAXkLOmntPZTwzAjM+b2qowyIOcR1hgRDTJ24Fi/iFThFvFmgwEFP0f8dJLfO0u2d2GbiaFZJSaonzf1V1r8VnPNKbxuIRQPvcuAdAz2z/mMtfCoxmMfnseEG5otITKtCmmr3F9wMyIfNFk1stJ0/lnuZbNz73QxEB3ltUU9HTWMxWeo930N6qD9Jp7M1EBdabk+rMdJphSYb1qnFdp6ODknaDguethNlsgpZK+qDZtbkOPOu+LiAs0e7/Z/fDI/pz6n84uPnah1CE3zLAVl7CMv2OQqj+R5ilQaKc+rZtwIUu2YtgjuoJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648148; c=relaxed/relaxed;
	bh=cS7nE5khPgBWpOEMOvb4CKGWX5TIR5W21REj6hWcDio=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=l/RRiqpj/IPg1GdfkNWzXUwkSe4tXVGHICIDIvxz2TVE0u+VqEuXwOC2Ke8PxhXumJPOChlR+rXEjpnkSTTxO2FSdHYMxiPe8959A01YPrc6KnIJQ4H62oG0Kc+KRdZvA6YFRNGRe6bUafniu5idzhqgL/G/jXRCjUH22GRfSVaMMGxkbuwxkk/DRmGkPIwfoqDlYnX3tZEXAUkA/CiRqBS6B29o6LMwHlvii7HtKVTcjTWV4gwaua6lLGfLq2EGllDo3Dn2+7HjAtaIOgjAbchNyzMIoufDK1r6SRcWsPBhRBt+jUlZj+EjMJawP2aRDYlD4maz3WS4JDbfi5tsHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSq3hDmn; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSq3hDmn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhsv6D1Nz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:55:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02AB56205B;
	Mon,  7 Dec 2026 12:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C081F00936;
	Mon,  7 Dec 2026 12:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648145;
	bh=cS7nE5khPgBWpOEMOvb4CKGWX5TIR5W21REj6hWcDio=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SSq3hDmn8xwA0kuIMP+kaLfaoCgn1UKER+o8FavRcDZyvu31wweQ9flqZJr038U1y
	 xidpAigYYgnyaoh7bCs8mCVNR3/i092sAAExzISc3rxRPXZsMHoNxXlZlYix/OZza1
	 7G0qmQfa7lXxEeiFhsIm3RtFY8ajSkvV9rmhkh+lsfhDa8M9/fRFCRpJlxhtIlO802
	 yeWSwqQSqCF5PAOqwY3AKx/w6OdGV2r6ajzm/lNdF6lqIJnCNscd+fgZN63R7oOGEU
	 GioIQa4irDtlK2hCLDmPpRILLJB6JnsiYmk0Cv+ZH50P40Tyctn17JNV2dDu93/n3F
	 mjs4PZ0gf3mWg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261201021633.1869880-1-shengjiu.wang@oss.nxp.com>
References: <20261201021633.1869880-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: reset prefilter exponent adjustments
Message-Id: <179640852749.164407.10398535910643805186.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:22:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=w+UuXysmq2SLpdGrREymhbW5nGtE9KglrjGaPyngk5o=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1pw7/bKpVFFGsTQ/kP+UzNKSM/xfKh/8X7vo4xKfz
 CVuL1UUOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRTFNGhpchVsVHWe7f3CKy
 6fmPhK/TDh3Yx99Zo6rclRwY9nhRVhHDf3fZjxLn3FxfHi9aaC+09KjL9uID0T/utS11y/n7OSD
 ZnwsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 10:16:32 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: reset prefilter exponent adjustments

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: reset prefilter exponent adjustments
      https://git.kernel.org/broonie/sound/c/419ba4ac1315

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


