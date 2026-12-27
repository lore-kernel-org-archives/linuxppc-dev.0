Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9636F606A697
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lamoQKYz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysQ36lbCz30fh;
	Tue, 29 Dec 2026 10:05:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798499147;
	cv=none; b=lQfbTmUJZOJzjjes3AbVOzkUs9lN1j71ildIyotlWKHj7vf1PjAq2+19wZ56i2lOcLuP45yEW6h1BriRolBprvb+Y5zZIlMoNkZmuhbEW1CcqXfEP4qjUtzbq0HySm2b7vjfjkCwWq2MEdqbYKLgVhAy90LbUXyg6RXBmSv/Q6bmL4xEa4u9uI0nZQdXZH/ShteFkzLqz5i4/bZy/9W59X85XTpto3sN5oXusbRRojtu1S6zoKLJWQ4OfohVAqHRC3Uw3vP0UF5rg2KXWONh+F7p0823su21VracJ86bTT/4CYAQgACZWqrxLpJs+rjV2YubjB80Mja0FRFNC60Ntw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798499147; c=relaxed/relaxed;
	bh=isnGMsiJPGalq2+yuiw+W81rcaebGQZIpR/6dKqwaas=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=lYLz1yk2YMCYHq/ZCaPEJUS9JtB55zlijFh1yZCPcfGngEoLN+i625qaQihG6FunAq+sTTa16w9HBFfT+eWxaS6QHYszp7vvXMJQzxsJKOfvr83cib+KoD9DTN7K3aLDgLakDPq8L1TeDbY1Y3kakgPEfk4q3hhC7WfKWFg/s5T5KO33DM6TSs7SQfRVG4C/JERUWpx1BLLU4PzM3/MWmtZpCbAC2Wme79cE05F58V3eeSNRobsqCH0mKSd2DLfqihc0C/y46odw9sj0+KjFY3Z/2136wm7snO2ai5XyZnKipbRMMDai/FPOuBIefAy7Gd/kGepfph3lBsrJUrLW2w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lamoQKYz; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lamoQKYz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysQ30tgTz30WQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:05:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF2F3400D7;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A621F000E7;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499144;
	bh=isnGMsiJPGalq2+yuiw+W81rcaebGQZIpR/6dKqwaas=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lamoQKYz/sV4mXShj92trWlyZfCBHoUC7flwReUZ0SQUf4HXicF/lWcNBdAoxv730
	 u5lcK14PB/Hx+VEJWb0y/WyLXaUx50goI4kteIcthiEWbEevdR2dPMCI7+fZn8uUwx
	 1TXSvMxbhutUuWvoNdL6blZjUsDF/W/hCaSW15/aOOB2THm3ukBKxmQ52L/1JtMax3
	 1NbuPtsYluReELCN+xbaYWEhRdry3Zhhs3pgG+Bj88ie3NGbjGOGoY/iOrm70fGNM4
	 ICQkOECjdxwgGNXcn11ZUQm+tNHMiUx0FcyMRBRo6ZTK/kyP3Wz6hKbBA2cfEwy3aP
	 4oNlNwJlJLYRA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id BDD054363667;
	Mon, 28 Dec 2026 23:05:42 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
References: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
Message-Id: <179833437158.962067.2773671426398456039.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:19:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=q3i/Vr7jz18par34UU5UvNnRLeMJkaZ9P4vEYvQRcS0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXrs9apIr5ZfNqD4hLsJqvea0cWwS83puvdeL329iu
 5lSvCe9o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPR4WRk6PD8IK5xemNP74Uy
 2Zj2ygtPLbO5NP0WanbempGQtjgpiOGvoB83X1XePsmrpZPC9Z+cMkh/+yrL8OznVSmca92vRl9
 lBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 18:32:15 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
      https://git.kernel.org/broonie/sound/c/bab809c3e077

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


