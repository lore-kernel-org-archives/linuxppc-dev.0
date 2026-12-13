Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38341606A339
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAZU/RdH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRW74Jj1z30hg;
	Mon, 14 Dec 2026 02:07:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797174451;
	cv=none; b=YJvRld8ndoC1tOVZlZEpKsXnlJadPYXx/1fo6kBsk2yzPHfd9I5QqMxID8DTjkO73+mwQCS3uKFNi7rmsPwLPoTRLO/Yt1cemYz+PZ8tbfDA+sAhtKEtru31X5Kx6rtfdCV05t30TYKNJatfFjk1yhrpeZJuwO/AdtZ77KGQw0ZOjag9idWPxwpK1AnzQkMle6Oev5rzG4DgUvV34uTFyAUgTu6bjyeBNze3gKAvMzzTWhDkw569xiR8ZriSd/gIo4Qc+9fo7k0aIR03bNVUQ8D0fR3udbPMj7dALOGjsFyLOt1kZtJTgGe+elXkmwB8MoSl/wycW+SNUUlvdm7Qrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797174451; c=relaxed/relaxed;
	bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=hWaJq/oyN5n1Ejf4Rn3QiMP2HUW+IK+GtI95sFaj+MdAzzQUXnq0al8AtiT1WTrLXkxxH5yPIfOGixoT0dXtdi7QtrbVTzr6/9VfB6tdWDzVTOPsytxAiupQCJm2j1BNHmMwVQUGzgOFPJn3O7DuCOPO3qIMhaNtSqR6NDho8xTnEmcuskdk4ThURcIQJPdB0lzV2ptip5+J/RCNhSlwncmBVan/uHFIOlOlQ7/FGxZgw2TY7wfCK0Y+kKTL7QypE6CjWkUTurR4UNuagLpzEW/kfkQ7yeFgWfYCoWy+c/94yag2Xn5/Vco7qb2NzSeoHRJik8eBf69QgRkT94t6Bg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAZU/RdH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAZU/RdH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com [IPv6:2607:f8b0:4864:20::1334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRW61lkyz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 02:07:29 +1100 (AEDT)
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-386c336eab8so2282547eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 07:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174447; x=1797779247; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=xAZU/RdHNHwj5hoSEm6pbV/qSgd0XK6owUsbN5/ptm/bByeWK2P/GeDC1NqT9jOWhT
         VSFprydoWlCi/Xd2Yul9XewXLkygO1jdYBVK41wT7IloAlJDYT7FyvXUYm54nqF0T6CN
         ynNmLF49Dal9ZsBIHsD3wSr6TkUV54is1WtT91Ymda7/EpvL13FqlB579w+ILGiJO4Bz
         qO/hgLBK26ZlD66xgveWW2MTsPm8jq28csJA+W3pr+9AERaCewUdsyS+lRfEGK1Ljd6v
         iFK0+nIkq+nnZYcKIYn57IjGbygwkPQNxe8Dq2jUzBJVBUambYwTiEb2jZOZexdPmuVv
         7xaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174447; x=1797779247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=Y9fQEfZLYE8t3wjy2DTmbheIcYuZ/Ef06a/bnjr7eA+cmoPFROZpZV7r2NgE28amjg
         i8ArUJgaB0UmFui7G6ZYxPxkQjgntcF9WFFRAWHOTiIJNurmEHOZqDcy5V6zU1EHaM0w
         AVjZtVGeONm09todDuP/BNLiGZA0tj+XFjQt/ggTz8n8XJpibSEdEsaYeHTkQPYrioHv
         Vp+VRSV3DqJXtg/hxky0OPZyX0dVyBblR13dmEjbyShv8ESuDUPtcXQa0y3p9sufqPkm
         SxC9eyVVu+xfb8nMs1/rqbIsSX1e08oJDj8SrEeeVeGRx+ZQpAZjA8JQx9vKHgIGSFGG
         D8ig==
X-Forwarded-Encrypted: i=1; AL+hErHgAb8tTCDGeUTpzi6KbXNftIiMtbLoTF9Shiey5DJANLoVdCbDYMhPU8knbZwa3n4jq2QZKs1E+lRzcl0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHdjZsPJ4zEE3ggVs1qmvFIb+/bYzpj5g0dOjuy6L3nM7+BC2Bi
	wlC7jIEyUE1n0QIhzHrL7zloXYUT05OrUhTiaudYzrjdkwQK1k4Enrqz
X-Gm-Gg: AZFdTZdfQpC2IJM6YU7wPbXhdpunYUcSGIqt39irlZTr8sTg/Qk2wFhIUGMPmzIn/9Y
	PECyj1RroJTcvxQ3k6N8hBGCtN4g91AvygoGBvlfJUBG8rQJJ9wySsRVFih75N6g7lFZ9/D9qKt
	yLRO/62bKkpeqE6BPF5Qlth6EuW7sGJHn0s5koWphLHu/RUznSB/RrstY+IZ709P76y6H0NuJZD
	g5CFtM1AAbsKdD8WBU+LqwbiV43oJ2uHMKie6o99f+1m5UVfoB+ubt0nmsQfzdtkOqbPVNHycTe
	qQ6H+GuKCjZOYUR+Q1P5M9pQBEEPlcAbSTWumGbqUA/OumW04cox0/QRw0m8YtFYdlFSNfewRQM
	34xtbDMVuYlo6S0o1+w7WE4iRJWSzC+Ba5nBvudkvRRRk/vgXEiX7FTydsgkdIrhUVY8MVabSCo
	KA5aGaTkHsuPNC2cVrsDGcs6qjNgS3tR9d53+YEGU/GtYFrnNZIJ7J5V2Z0dqObzGflzpOu5hTo
	vNax9kJNfuGFRAjzdZKYlQBD9ZMnA9NhN6jrIEkr2Zjs/ULdfoMoynx9iT3O+9P0J5Y5FFQFrMj
	Closw2Yv4xCj+Yp8O74BjB3atiOiS9uzRU1KX/W2RI7yfpPhQd1i9l0=
X-Received: by 2002:a05:7300:1486:b0:381:761b:f335 with SMTP id 5a478bee46e88-389f4c1b4bamr6581295eec.6.1797174447055;
        Sun, 13 Dec 2026 07:07:27 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:26 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 0/3] dax/bus: fix error handling in __devm_create_dev_dax()
Date: Sun, 13 Dec 2026 20:37:14 +0530
Message-Id: <cover.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While testing DAX paths on powerpc as part of HVO generalization series [1], we
came across these issues in the error handling path of __devm_create_dev_dax().
These fixes addresses memory leaks in it's error handling path (which are
unrelated to that other HVO series).

[1]: https://lore.kernel.org/linuxppc-dev/qzfluc4f.ritesh.list@gmail.com/

Ritesh Harjani (IBM) (3):
  dax/bus: Fix dev_dax range leak when device_add fails
  dax/bus: fix device name leak in __devm_create_dev_dax() error paths
  dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

 drivers/dax/bus.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

--
2.39.5


