Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A43606A33F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 11:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8Xq+U9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlVzX0FRGz30WF;
	Thu, 10 Dec 2026 22:36:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796902615;
	cv=none; b=OUEsW5RO5AFOPRny5IZd1Zvj5x30Op7EtjfJc9AP07TuLenpSiETvx5CuGql247omkxNI6RoYw2qCRGS6pvVTeCnMcZP2OoaNkpiUaTd3wNIFlOCCcXCIQnbwsyL2rZFtJBiQzmIKtvWzU+CiePsQ4jmUrWwlD+KLLH39ruYl0V5IcjHqAgKAwGwAaeLw+9fHxJfRohTNav2HureyANHKGw7PKZESkvzaq4n/E10krUaXiVJaU18DCwFblPg4ChY9eq7+Bi56FE1gkybZae50BtWVVy6VoY3M3qoHJW09bn8eEfyLLZmkgPTR3i6FTf3Q8TityCSHNlW17IUN9Ulxg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796902615; c=relaxed/relaxed;
	bh=NJnL0Fh4xc+nhR5R4lXQT3fVQ9ywwup4+jPAma+ttIk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Yf9t8Cr+WQeIwmscBgrZBELBi3kRGeTcjKe01GUXxg9gCPp0PMUsqP8pnjJ+RDSSpmlTB5C0wMpoqLy8giWWPU3flT0rIxUicSM6vHPSWu41EoGIlZK7oztTszOv9DOEDxiful2r6T8oYiHybMgSisKNEnGk53NEXBCojVMkM7C87CuNIcdXe7xDDTpOY3AT/f+0HTKi8dgH4y4T/JDXbFVYkXAaPMZ0nHgfZbxnmllYaE53jATz5IaSrpPVWAzvy60zqPLptcunvYGU8cyVMAHAJqB+xEGD1/6U+5oRMO1y4dJQH/xUwm6/333x7KhUIswspuiXXXacb3v8gERXuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8Xq+U9; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8Xq+U9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlVzW2zQ1z2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 22:36:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F51D612A2;
	Thu, 10 Dec 2026 11:36:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064FA1F0092B;
	Thu, 10 Dec 2026 11:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902612;
	bh=NJnL0Fh4xc+nhR5R4lXQT3fVQ9ywwup4+jPAma+ttIk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ec8Xq+U9LdJRAS6su9Me0zrEEUvQ/m0k6zHHUqXhpE+REzS32U6bGQoodwDZPZm/N
	 C/2jwUCh1zMjuG2F41K/KPIeXd3XbjnC7dkVVFLWVSqT9emYFBrqZSCvocsB5ckmm+
	 p9+mzjTUtVx2NkSTi7KxcSyrWvcoH1j41f4hYL89gRkG8WSgp7bxlMiEEYdWmf8Rps
	 XVfyBhTbThPh8oydgbndTHUgMsoHKuYLGElLtJ55D+aFpLHjz8zNMaHvBVGwMX8qUn
	 tB5n0yQ+1l9va4eQGEA23yiu4j63AZQn82QU3gw+9aPuOfDFucgSb7p4svmR3//oeb
	 G6evf5vDEI8dw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Viorel Suman <viorel.suman@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261203032545.2079364-1-shengjiu.wang@oss.nxp.com>
References: <20261203032545.2079364-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_xcvr: Check the IRQ status read result
Message-Id: <179685728811.65207.2693188755266484650.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:01:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UeqQsMxbRB+gshC7TS2a0cV3zCn2s2S0os9QuVf3w4E=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+i609x3+9prj7ck9DnabN5avM45ayNhk2dUc5rnzi
 3zQmYv3O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR7kBGhqbE6WwCS+VF3rzn
 vMVXduy8P8/7z5MjPsSXPOtVlnFWSQSquL+jKCBVqvHZtnyvNnvu68adCRr7IsuefBT6bnayYg4
 vAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:25:45 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_xcvr: Check the IRQ status read result

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_xcvr: Check the IRQ status read result
      https://git.kernel.org/broonie/sound/c/d09764425be4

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


