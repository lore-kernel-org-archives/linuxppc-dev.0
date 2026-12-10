Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC466606A325
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 21:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql9fRcPi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlmSV2yTrz2xjP;
	Fri, 11 Dec 2026 08:44:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796939066;
	cv=none; b=Pb5rqp1yDST5AYQttdBjPri0s4GhEVYK8l8Rwg5ius7QZ4ebtYD4UFtI3dvKViEjwIZN5MSdiwR3DpFHATESZG/l3MPLjVYF3OH1p+sQOGoAHDjaD8ZJNCTmll4CiyxWlRl6MrXYw/AdSACoIROfaEmFCL1bnYLKhUxXEc9sHjHqMxUjvladU7Jaj69xNfyMw4CXmssI42uY0ppTz6Be+RmsScidLxs8vL1p29jzOPaHMSUZDkuuqLTMAZ51mOfUnkwlh9a2Idqvds1Zcj2w9psmYRMhxpzbZekZqFaaeSoAZfGYNrpgL0t+eZKP3JyxdEYqvEhXBfkW/pvcnO9oVg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796939066; c=relaxed/relaxed;
	bh=64CQo3YKdKxDdLUt4kB0A90EvNK+5vVRk9Sdcd8YX5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=SoxOY7iDDpXRelASv17eRlVSKwlEa10Fk9OHOmWB51ngKJtzw6q0ABWE7rT7VUj4JFZ2iL3agLfcQjzD/wG5id9GqPv/pOcII0tUG37jOkvZjPZ7hbg6Eivv1vsN3ohycDTXSrwIM0kaIBzIQ31YtWknCmJ/lNsgJU0LEUvpfLD0t71yBzG9yHDQQxGLvhrlqL1y/6rBmLwNLle3bZQ+DTr/mfksNCYBfkrU8HrFLBZB5xqkiRxsu3S9yGNFNa4ozScZYQqsMBzwILxq2WOpOs+DNB1pFBi2sfLu097+fjNYm5bghLqbgqRhj4b3vbHgL+9/f86Jm5PfK+mWWAaSIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql9fRcPi; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql9fRcPi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlmST5yysz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 08:44:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6A8943E62;
	Thu, 10 Dec 2026 21:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DB31F0092B;
	Thu, 10 Dec 2026 21:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939063;
	bh=64CQo3YKdKxDdLUt4kB0A90EvNK+5vVRk9Sdcd8YX5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Ql9fRcPi9gCHcI+lB/FzEml90tNkIdkddeKcOtsN6i2tLoKvPmQsAWMZXqdB7mT0n
	 UgEq05r/nrhmcNGWMursgoNkeBYDnyH1qynXOX+860/KzkLpIIkf3XGs/vnT7TiX8b
	 R+3lXGfEiDAeC07rYYsjsCExGMj0GtjJ0k3rd/Jh8zlbIoRZr31LnXmCG7pu8CnoR4
	 JtFWABoLy6pRR5TS82hQqbGzFFl4IJkZw5b2eyork368p6boqWkFy4vjzNeArfhf7o
	 U2r55HtwZrhSARe6DuOk0VP5HXnM3XzLQK4GyrSgsv8EuAdYQMZJ+NDs8nPBnOYEqI
	 oV4xOOdMumWGg==
From: Mark Brown <broonie@kernel.org>
To: shengjiu.wang@gmail.com, Xiubo.Lee@gmail.com, festevam@gmail.com, 
 nicoleotsuka@gmail.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261210020957.2465166-1-shengjiu.wang@oss.nxp.com>
References: <20261210020957.2465166-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_sai: Enter cache-only mode before disabling
 clocks
Message-Id: <179692980484.176092.14732964597555037883.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:10:04 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EbcJa+/Nz6VtAomioUwJFxr91W6Qv2i537nTEEziVCc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlZU0MOvesP8/j8P1gvuE0bt+dK9rXVPRzvO55wyvQr
 bR6yb1rHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIQhXDPxuH8/Vlsv8kfFkq
 qzO+yJUvsEuedH9Srx9byMG5X+frcDIyzH8Xe2fvxKkesYws5RprrkiJ5W8P6z9mb7Pu8IIkD3M
 NfgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:09:57 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: fsl_sai: Enter cache-only mode before disabling clocks
      https://git.kernel.org/broonie/sound/c/c187bb58a2ca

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


