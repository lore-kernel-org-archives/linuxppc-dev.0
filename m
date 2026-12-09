Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0920606A680
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 11:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/y89skj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlVzQ3rBGz30TQ;
	Thu, 10 Dec 2026 22:36:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796902610;
	cv=none; b=T8bm3orqj9q+6T3etLcWLzeyvbxXCsbyEW5Nnr0gRpT1HBJ0fQB7L1/XAKGd6kMGIVkSwTR5i7bI9qV8EX+h6w5rILAC5FnXgv4uq76NCuOV7tjuUENsGf4aOWPgVG8tSIspPfwOdrYqf4gLZxKTueTkL95xltqx++lS5oo//jTOG/rpyqLYamKf7tVYYJElYH8+9GRv9IGuOG4FoKc2YxKXnmnw+el7uXh5vbKDcq3pGiWiVcQPOwZdqo28IwdLbymh/5SiivUC2KcHEfjchTNxJrMaVYUfwxIAyIejQx4F3k959UysARuSSlqIlNIlMhqT+kFuTJlpUzfTfDbEUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796902610; c=relaxed/relaxed;
	bh=D/loiDVQ8oaElf0ZEUPeJ3Mf/J9vnzKUHcZHqdsIhNc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=lSTwNNshtbIS3yve8qYj46ZjZK//ml55r0/NEqROuReb7nayZnRZVa/GKLtrZrsUui7ym+y5I1Z/R6A3wuO+2PWIDgr8JWHFO2SkxgOxIL/O1/yeaLY2thsnxsX9qUmoM/CH9GcAETf53JDTJXgWTUNhZafXiJ6tH4J3/JKiRlAnaNZ0XAES9Y2DJxrolVJ5pK3FplvYW9G4o/+Z+Mm7zAbKbts8qwqAmmsEBnMw6IBzh51wlY4hCd+APh2z7Wa/sM23lC7HHO/fFD67FfyWvuZswRRXVfK57SC0BPNSZehCcxC7n/SFPCTk1LiR/M5WR3jnsB00P2glZw+ztJMYjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/y89skj; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/y89skj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlVzP6gQJz2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 22:36:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7051E41170;
	Thu, 10 Dec 2026 11:36:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B4B1F00A04;
	Thu, 10 Dec 2026 11:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902607;
	bh=D/loiDVQ8oaElf0ZEUPeJ3Mf/J9vnzKUHcZHqdsIhNc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=A/y89skjPN3PVfRIGTZ5QKCO+srxyMJCeksyDw/cqPM4DcZeJuxFpfdPabRLyQph1
	 PGYYzYyJMRrJDVFBaPtxlKmi8QuxwnFHwHWF3Ylk1pz76VxO8HCTHQWNSExwHExmcH
	 pemfA5mjylokR6Brv3/scI0Lee+qJiYdPPIiO+VLrA01YXE93NOkPJBt8RaKrAQBVt
	 PeR0h9Q3IlVxU5UJE8WlTmcO2VBLujsx3iA9jZhMdjZoW0mbOzZjtdpNIkS6hPcPXt
	 sbIYzIq3o5GsZrKDif1LcLmQo7WYJ14PgF2/uOI0pUm5jOeVjiBEHfQvnayLh8L8zJ
	 HheYR1T4SiGpw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261203031044.2079126-1-shengjiu.wang@oss.nxp.com>
References: <20261203031044.2079126-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: check interrupt status read errors
Message-Id: <179685731868.65207.5458127005660147510.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:01:58 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jRH02JYkdpu727VL7q5K4/EL5SwEC2gzcmXrix8aAJc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+k6nWtq6HzvEU+x2snbeiaLa9pNWh3fcvDVTIfntS
 t5jCU62HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIcjAjw3+dB9xeW8ucnCfx
 nlzjebetSlSiU2Fv6I2VAgde27/wNmL4H/Niz53+rs6gJPmO7rC5VZuqdc5zefk+n/OCi1fKx9i
 QAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:10:44 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: check interrupt status read errors

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: check interrupt status read errors
      https://git.kernel.org/broonie/sound/c/96672158b759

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


