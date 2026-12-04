Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C331606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhsR6wgbz2yCR;
	Mon, 07 Dec 2026 23:55:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648123;
	cv=none; b=EdepplW+e0n7MipwbZ/jgU0vKPyaPdGXDm38mT8gn/nObwUoUKtiQSv8Ba+r3zoe2w3/rdky7jgUw3v+OBiKzLoA5CzoXKBXoKw+cZuQa7//3GzYchMtjrHXcHLa47i2onnDI4AauvDHqRAPeeqKdzVl1Ifmkq9iOGZKHVeNxGwaIVxWV0Zx+TezjTvpbaHhuCeidTO5kA1rZC91MKYlA7xW6UiqXWbN6K+My6v4vjs6N/uHfb/7dfrJVYbwj7jtASI+etBhPM3tyO1jPskuBc4uPvxeZFuNEbxTmJ01jB2H2aC7YRBPjuHVRrt6Nc9ZkRtZgQf43z6YLtpoIl8ABg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648123; c=relaxed/relaxed;
	bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=fehAFZyG3QUjmbI6ns6sNFENldMzP2wO7j6oWp0cdsg2Dg+JcwGamBi1Jd6XUM56/ZEPmVnV9oFFPUXtbDPNkhY9eEKOv0TfefiSB4KJh5TAgQ4UCftgQ7CufRuX/H/C8rxyWdciDR9ZFv00gLbNzh7QkpHvLRHt78uzGysspidoO3KQVZoU5CiVHxgY3giAwDUU+F+uR2Q1ajvaizdOlAsq1SlmRn7LBlLf9AXQQSKJoqfFvrGwkzExLg9I6mms2xZUP36YuFNfw08gVLZMXpxm1lWZqREMQfbZyOi36XT4yN26USwnIgWN68bnivMipNVNFg+X+EBsmNKajw5rgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhsR2d5Dz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:55:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 82B13620E5;
	Mon,  7 Dec 2026 12:55:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854C01F00A18;
	Mon,  7 Dec 2026 12:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648120;
	bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CMsWxonxXzzfGAGC5kWzg3WaJne/9B3qgFSTx1bOWEDhQPSvUaTz0aUuRVPWJnwYa
	 9c0Wb//0sp4GcN+H8271WpqFk1AnVNhc2cqwe0DqLKj5ucbkuIs0VA2C8Irg8eS01B
	 8HtYX86mIpKLanecx1xXFiGlIP4GJpmcf+6ptZmJZl2rKUIspPeonFHy1LbhauNguA
	 uER8zyOrxyIGZcm8/kHTR1E/Wt0fVLBujJxV2PaCp17r2yJObNvlWHaGiGYRrTcw53
	 Vtq2BeGoEiIoUH/SPq5zOS4ODRjl6fbxU0Q0C3z9sn07pc0BPvHrlkD7I8dJS3qSiS
	 5i3XjSy4dojcw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
References: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the
 component is gone
Message-Id: <179641214202.1226717.16115343500540073911.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:22:22 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8cRBLFwkrkFXu2xSEsLtYQ5QnnlICtx5M55upACDZHk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1myumNCymbHkHu9Tf6/o860zZawfvbWw+1bm+Db78
 pIYqQlTO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRXQqMDHMelHfZ82+b+fKT
 h/Wcm1PvT/P6zd0/PTaVcV7X/wWxS+8y/BXJ2SIpnbaHc0Ka4rz7Z1pdj+wS27hLJPgb07Ml2+M
 S3/ACAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 11:31:23 +0400, Arina Kharlamova wrote:
> ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone
      https://git.kernel.org/broonie/sound/c/369e4f2af640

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


