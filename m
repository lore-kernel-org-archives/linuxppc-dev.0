Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2234606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDNkMZUX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhr559P9z3c3l;
	Sat, 12 Dec 2026 21:04:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069877;
	cv=none; b=HfoxDzZuzRlhRP7IfUB+1K+QPJDMpZv12hWcgSpdK6cOs91wwz89Jfiy+cZYKw7muqviL7LxVzRDHAqnqPK8W5VeenIqZmOTXGZ5C0gWuLi2iMEUAAZ4GXsKufZy1OGoVxlia/rTR34kyiApAiguZ3XUE5gi6QQ7JdoU2Gco/V7/L9obazUmazITvkdDd0OWlOkgS0LmycDlZwAH4mwDoQCIiI7uQTzMJA0bAIQVEYHpDo0IMaHv954Tfhs6IjnS38uQp8tRbLDxZKvRABIqze8Rt3Gx8RjRdQnCJY7N2bgLyTx2KQF8XpUQfrX7CXFwPyI13TBXg7y8yX8ecxlXew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069877; c=relaxed/relaxed;
	bh=CJpJQp8A1MlH4sRTr6dXgm2wxHeelRd6gHK0sslPVio=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=WEg6itn39zRbmtgrN/x71t4+Q3iExiFAxgtlOO1NOkRsXpGLlR+ognz+7Ja/aTmG9rNH+7VK+zfiecOnBAE7sJclx2KRlASvElm0kWMHFpDPZOpVNh841H1apn9mBv5c+BKk2gXFIaAqfwvA2wkHrFNhaPo8GaGWE6n47sxcRY59zVbkZ7PDoCBVwirYYpLS6MAQwBvvX4ANmSSra+CkjPAa+++UJtZBPHYo7X8GEHVmbcL/26+vH2Q1vBmdzL1Ta9Yn93r3lqWEds/cgrjJ5lJNtn0vyRUhkziUEyWCHEegg9Atu/bLODxxQKkdvDso+HWJmv4G+jQRaJ8L1Howyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDNkMZUX; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDNkMZUX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhr50j8Sz3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5080618FC;
	Sat, 12 Dec 2026 10:04:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9391F01565;
	Sat, 12 Dec 2026 10:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069874;
	bh=CJpJQp8A1MlH4sRTr6dXgm2wxHeelRd6gHK0sslPVio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EDNkMZUXOI73sitNZX6Qj4dtB1X1i9VwSCgvO9PjLRzaxk9PU0dob+PnbE+PRUuki
	 oQ40t1AK3hwXAdc+kogTqC87zAYe3vIbmoJu4WzuHJkyMC7zJWpTbICpqJ0aga+Qgu
	 Gxr7ivZ8PvA7su48NbeFs/el0Bw5fRZAOht0veLQnuyE1W9JR69OQ8yn8EPnsBaI78
	 xhgw6V2rbHQaQH4jHGcfGfgjzG2gyfFTPZCHtz38Um51fLiWy/nO3wlM3agWtndEL+
	 jDhnpfXOIYTPW3L4s3wCVUR9dbqRjICixVZGQKK5Xec0xaw6simkoWB+R4lySToQBW
	 /os9ledBtBVZg==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: richard.genoud@bootlin.com,
	claudiu.manoil@nxp.com,
	oss@buserror.net,
	roy.pledge@nxp.com,
	Haoxiang Li <haoxiang_li2024@163.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
Date: Sat, 12 Dec 2026 11:04:07 +0100
Message-ID: <179706983800.3104288.13652892806533395244.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202034811.3988411-1-haoxiang_li2024@163.com>
References: <20261202034811.3988411-1-haoxiang_li2024@163.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=542; i=chleroy@kernel.org; h=from:subject:message-id; bh=AwymRU1BNG5t17xq9PekXYVWNcBnwD9zHZ6ReD3dEnM=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyij48K4XUGVfpPp7mU3U1vTvLjeWrmtJCN5mZuf8J HN3btzWjlIWBjEuBlkxRZbj/7l3zej6kpo/dZc+zBxWJpAhDFycAjAR1/cM/0xnzd2979438+Ym ldeHzDqUm19eml4czf/cpLR45gN3ZR5GhgOsNyv+2M1g1FjN4pk5V2td0qPHbp8r+uZUh0VN2/n 7LCMA
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 11:48:11 +0800, Haoxiang Li wrote:
> fsl_qman_probe() allocates the FQ table. If workqueue allocation
> fails, the probe returns without freeing the table, resulting in
> a memory leak.
> 
> Introduce qman_free_fq_table() and call it on the workqueue
> allocation failure path.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
      commit: d6f886605b8fb9621fb246cb41fbd619dc34e0ed

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

